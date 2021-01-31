From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudfoundry-cli: 7.0.1 -> 7.2.0, switch to buildGoModule, relocate
Date: Sun, 31 Jan 2021 16:58:01 +0000
Message-ID: <111482.rc567453791@nixpkgs.nixlore.dev>
In-Reply-To: <111482.patch.1e01f697c2a8@nixpkgs.nixlore.dev>
References: <111482@nixpkgs.nixlore.dev> <111482.patch.1e01f697c2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111482#discussion_r567453791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix b/pkgs/applications/networking/cluster/cloudfoundry-cli/default.nix
> @@ -24,24 +25,16 @@ buildGoPackage rec {
> [...]
> +    "-X code.cloudfoundry.org/cli/version.binaryBuildDate=1970-01-01"
> +    "-X code.cloudfoundry.org/cli/version.binaryVersion=${version}"
> +  ];
>  
> -  installPhase = ''
> -    install -Dm555 out/cf "$out/bin/cf"
> +  postInstall = ''
> +    mv "$out/bin/cli" "$out/bin/cf"

```suggestion
    mv $out/bin/cli $out/bin/cf
```
