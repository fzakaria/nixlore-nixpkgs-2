From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:12:18 +0000
Message-ID: <209099.rc1072607656@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068735673@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068735673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072607656
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +          if subpathInvalidReason path != null
> +          then throw "lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string: ${subpathInvalidReason path}"
> +          else i + 1
> +        ) 0 paths;
> +
> +        # The trigger should never evaluate, but if it does for some reason
> +        # we'll still throw a good error. abort so it's not `tryEval`-catchable
> +        fallbackAbort = abort "lib.path.subpath.join: This should never happen and indicates a bug! Some passed element was detected as invalid but we couldn't find it!";

I don't agree with making this error even more verbose. I don't expect this code to be updated more than once a decade, and once it does we have extensive checks which should catch such bugs fairly easily. In the exceptional case where a contributor encounters this error they can still just file an issue and the ping will reach us somehow in any case (git log, PR searches, etc.).
