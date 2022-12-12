From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 23:55:57 +0000
Message-ID: <205190.rc1046530424@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1046431458@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1046431458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046530424
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,172 @@
> [...]
> +      throw "${errorPrefix}:\n    Not a string"
> +    else if value == "" then
> +      throw "${errorPrefix}:\n    The string is empty"
> +    else if substring 0 1 value == "/" then
> +      throw "${errorPrefix}:\n    The string is an absolute path because it starts with `/`"
> +    else if match "(.*/)?\\.\\.(/.*)?" value != null then
> +      # We don't support ".." components, see ./path.md
> +      throw "${errorPrefix}:\n    The string contains a `..` component, which is not allowed in subpaths"

At least this still expresses intent, rather than a potential misunderstanding that kinda worked out.
