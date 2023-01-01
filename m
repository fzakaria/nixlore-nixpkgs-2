From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 21:38:35 +0000
Message-ID: <158486.rc1059797463@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc1059694764@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc1059694764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059797463
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
> @@ -3,32 +3,94 @@
> [...]
> +    programs.singularity.packageOverriden = (cfg.package.override (
> +      optionalAttrs cfg.enableFakeroot
> +        {
> +          newuidmapPath = "/run/wrappers/bin/newuidmap";
> +          newgidmapPath = "/run/wrappers/bin/newgidmap";
> +        }
> +      // optionalAttrs cfg.enableSuid
> +        {

This style would be more compact.

Unfortunately, `nixpkgs-fmt` seems to insist on having
```
(
  fooFun
    {
      foo = "bar";
    }
)
```
between parenthesis.

Maybe it should be considered a `nixpkgs-fmt` issue.
