From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:14:28 +0000
Message-ID: <209099.rc1072610893@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068741730@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068741730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072610893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +          else i + 1
> +        ) 0 paths;
> +
> +        # The trigger should never evaluate, but if it does for some reason
> +        # we'll still throw a good error. abort so it's not `tryEval`-catchable
> +        fallbackAbort = abort "lib.path.subpath.join: This should never happen and indicates a bug! Some passed element was detected as invalid but we couldn't find it!";
> +
> +        # Evaluate the trigger first, if that succeeds evaluate the fallback abort

I like the comment here, `seq` is not well known and we should justify its use
