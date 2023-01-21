From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivpn{,-service}: init at 3.10.0
Date: Sat, 21 Jan 2023 17:46:25 +0000
Message-ID: <211888.rc1083315902@nixpkgs.nixlore.dev>
In-Reply-To: <211888.patch.01dec0c6cb6f@nixpkgs.nixlore.dev>
References: <211888@nixpkgs.nixlore.dev> <211888.patch.01dec0c6cb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211888#discussion_r1083315902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
> +    "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
> +  ];
> +  postInstall = "mv $out/bin/{${attrs.modRoot},${pname}}";
> +  meta = with lib; {

```suggestion
  version = "3.10.0";

  src = fetchFromGitHub {
    owner = "ivpn";
    repo = "desktop-app";
    rev = "v${version}";
    hash = "sha256-oX1PWIBPDcvBTxstEiN2WosiVUNXJoloppkpcABSi7Y=";
  };

  ldflags = [
    "-s"
    "-w"
    "-X github.com/ivpn/desktop-app/daemon/version._version=${version}"
    "-X github.com/ivpn/desktop-app/daemon/version._time=1970-01-01"
  ];

  postInstall = ''
    mv $out/bin/{${attrs.modRoot},${pname}}
  '';

  meta = with lib; {
```
