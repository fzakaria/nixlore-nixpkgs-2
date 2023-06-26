From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Mon, 26 Jun 2023 14:25:40 +0000
Message-ID: <238702.rc1242288558@nixpkgs.nixlore.dev>
In-Reply-To: <238702.rc1235277390@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev> <238702.rc1235277390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#discussion_r1242288558
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wsl-vpnkit/default.nix b/pkgs/tools/networking/wsl-vpnkit/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp wsl-vpnkit $out/bin
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/wsl-vpnkit" \
> +      --prefix PATH : "${lib.makeBinPath [ dnsutils gawk iproute2 iptables iputils wget ]}"

I tried taking a stab at this but I know too little about resholve to make the experience smooth. I couldn't get it to work, although it did detect a few missing things. It is however much more complicated and I couldn't figure out how to do the VMEXEC_PATH and GVPROXY_PATH commands which needs to be injected. If I set them resholve complained about "Unexpected absolute command path.".

This is what I have so far:
```nix
{ resholve,
, fetchFromGitHub
# Runtime
, coreutils
, dnsutils
, gawk
, gnugrep
, gvproxy
, iproute2
, iptables
, iputils
, wget
}:

let
  gvproxyWin = gvproxy.overrideAttrs (_: {
    buildPhase = ''
      GOARCH=amd64 GOOS=windows go build -ldflags '-s -w' -o bin/gvproxy-windows.exe ./cmd/gvproxy
    '';
  });
in

resholve.mkDerivation rec {
  pname = "wsl-vpnkit";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "sakai135";
    repo = "wsl-vpnkit";
    rev = "v${version}";
    sha256 = "sha256-Igbr3L2W32s4uBepllSz07bkbI3qwAKMZkBrXLqGrGA=";
  };

  installPhase = ''
    mkdir -p $out/bin
    cp wsl-vpnkit $out/bin
  '';

  solutions.wsl-vpnkit = {
    scripts = [ "bin/wsl-vpnkit" ];
    interpreter = "none";
    inputs = [
      coreutils
      dnsutils
      gawk
      gnugrep
      iproute2
      iptables
      iputils
      wget
    ];
    fix = {
      "$VMEXEC_PATH" = [ "${gvproxy}/bin/vm" ];
      "$GVPROXY_PATH" = [ "${gvproxyWin}/bin/gvproxy-windows.exe" ];
    };
    execer = [
      "cannot:${iproute2}/bin/ip"
      "cannot:${wget}/bin/wget"
    ];
    fake.external = [ "ping" ];
  };
}
```
