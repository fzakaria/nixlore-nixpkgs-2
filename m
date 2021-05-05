From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Wed, 05 May 2021 18:36:38 +0000
Message-ID: <121758.rc626807286@nixpkgs.nixlore.dev>
In-Reply-To: <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r626807286
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
> @@ -96,6 +99,21 @@ buildGoPackage rec {
> [...]
> +  # we're using the default configuration.
> +
> +  # seelog.xml isn't actually required to run, but it does ship as a template
> +  # with debian packages, so it's here for reference. Future work in the nixos
> +  # module could use this template and substitute a different log level.
> +  postInstall = ''
> +    mkdir -p $out/etc/amazon/ssm
> +    echo "$(pwd)"

```suggestion
```
