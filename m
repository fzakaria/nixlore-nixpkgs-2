From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Tue, 13 Sep 2022 10:54:12 +0000
Message-ID: <188301.rc969470244@nixpkgs.nixlore.dev>
In-Reply-To: <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.patch.dbbfab8382fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r969470244
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +        # Fix the problem of store paths names causing a rebuild every time they change.
> +        let baseName = builtins.baseNameOf src; in
> +        if builtins.match "[a-z0-9]{32}.*" baseName == null
> +        then baseName
> +        else "source";
> +    in
> +    cleanSourceWith {
> +      inherit name src;

These two lines can be simplified to [`filter`](https://github.com/NixOS/nixpkgs/pull/112083/files#diff-31011afdfc8a081afccc0785972f74249cf02ea4d10bc41d6b0af992733c9de8R114) after the other changes.
