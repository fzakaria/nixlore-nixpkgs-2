From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Split out CoqIDE by default when Coq >= 8.14.
Date: Fri, 08 Jul 2022 09:47:05 +0000
Message-ID: <180385.rc916654731@nixpkgs.nixlore.dev>
In-Reply-To: <180385.patch.ccbb9cfe9468@nixpkgs.nixlore.dev>
References: <180385@nixpkgs.nixlore.dev> <180385.patch.ccbb9cfe9468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180385#discussion_r916654731
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -59,6 +59,10 @@ let
>    version = fetched.version;
>    coq-version = args.coq-version or (if version != "dev" then versions.majorMinor version else "dev");
>    coqAtLeast = v: coq-version == "dev" || versionAtLeast coq-version v;
> +  buildIde' = if !isNull buildIde then buildIde else if coqAtLeast "8.14" then false else true;
> +in
> +let
> +  buildIde = buildIde';

What about ?
```suggestion
  buildIde = if !isNull (args.buildIde or null) then buildIde else !coqAtLeast "8.14"
```
