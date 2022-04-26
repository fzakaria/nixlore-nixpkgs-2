From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarm: add entries to passthru
Date: Tue, 26 Apr 2022 08:11:15 +0000
Message-ID: <170048.rc858416458@nixpkgs.nixlore.dev>
In-Reply-To: <170048.patch.a93aed5bab97@nixpkgs.nixlore.dev>
References: <170048@nixpkgs.nixlore.dev> <170048.patch.a93aed5bab97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170048#discussion_r858416458
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -472,14 +475,27 @@ rec {
> [...]
> -          mkdir -p "$(dirname ${lib.escapeShellArg x.name})"
> -          ln -s ${lib.escapeShellArg x.path} ${lib.escapeShellArg x.name}
> -      '') entries}
> -    '';
> +  linkFarm = name: entries:
> +  let
> +    entries' =
> +      if (lib.isAttr entries) then entries

```suggestion
      if (lib.isAttrs entries) then entries
```
