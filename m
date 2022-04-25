From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Simplify negated uses of versionAtLeast, versionOlder
Date: Mon, 25 Apr 2022 22:52:53 +0000
Message-ID: <170320.rc858085567@nixpkgs.nixlore.dev>
In-Reply-To: <170320.rc858024271@nixpkgs.nixlore.dev>
References: <170320@nixpkgs.nixlore.dev> <170320.rc858024271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170320#discussion_r858085567
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -56,8 +56,8 @@ let
>      args.version;
>    version = fetched.version;
>    coq-version = args.coq-version or (if version != "dev" then versions.majorMinor version else "dev");
> -  versionAtLeast = v: (coq-version == "dev") || (lib.versionAtLeast coq-version v);
> -  ideFlags = optionalString (buildIde && !versionAtLeast "8.10")
> +  coqAtLeast = v: coq-version == "dev" || versionAtLeast coq-version v;
> +  ideFlags = optionalString (buildIde && !coqAtLeast "8.10")

Adding `coqOlder` seems like a reasonable further cleanup. But there are other cleanups I’d want to do there too (like…what is up with these bizarre non-transitive [truncating version comparators](https://github.com/NixOS/nixpkgs/blob/87d34a6b8982e901b8e50096b8e79ebc0e66cda0/pkgs/build-support/coq/extra-lib.nix#L4-L68) that get [monkey-patched into `lib`](https://github.com/NixOS/nixpkgs/blob/87d34a6b8982e901b8e50096b8e79ebc0e66cda0/pkgs/applications/science/logic/coq/default.nix#L17)…this is what half-open ranges are for…?). So I’m inclined to defer that discussion to a future Coq-specific PR so as not to bother the other maintainers that got automatically pinged here.
