From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Simplify negated uses of versionAtLeast, versionOlder
Date: Mon, 25 Apr 2022 20:59:55 +0000
Message-ID: <170320.rc858024271@nixpkgs.nixlore.dev>
In-Reply-To: <170320.patch.00e66f10fa11@nixpkgs.nixlore.dev>
References: <170320@nixpkgs.nixlore.dev> <170320.patch.00e66f10fa11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170320#discussion_r858024271
X-GitHub-Login: Mindavi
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

For these I'm wondering why there's not both `coqAtLeast` and `coqOlder`, now there's still negated usage.
