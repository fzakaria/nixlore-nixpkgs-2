From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Sat, 14 Jan 2023 19:26:50 +0000
Message-ID: <209099.rc1070392738@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068714681@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068714681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1070392738
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      => <error>
> +      subpath.join [ "../foo" ]
> +      => <error>
> +  */
> +  subpath.join = paths:
> +    assert assertMsg
> +      # Fast in case all paths are valid
> +      (all (path: subpathInvalidReason path == null) paths)

We shouldn't use redundant parentheses here, because if anyone doubts their understanding of the language, they can use common sense to infer how the operator precedence works here.
Yet, if someone sees redundant parentheses, they may start to think that their understanding of the language isn't good, even if they're already quite productive in it.
