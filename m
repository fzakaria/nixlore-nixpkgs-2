From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Sat, 11 Sep 2021 13:20:33 +0000
Message-ID: <137003.rc706612491@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r706612491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  arch = "amd64";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_${arch}.deb";
> +    sha256 = "0fq4gb4pib5bm5bdh9qr1xszzwn8ryar0n3a32s333zq5hpv9xb4";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "jigasi";
  version = "1.1-195-g65ef768";

  src = fetchurl {
    url = "https://download.jitsi.org/stable/jigasi_${version}-1_amd64.deb";
    sha256 = "0fq4gb4pib5bm5bdh9qr1xszzwn8ryar0n3a32s333zq5hpv9xb4";
  };
```
