From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Implement splitString using builtins.split
Date: Sun, 18 Oct 2020 13:27:41 +0000
Message-ID: <100953.rc507149654@nixpkgs.nixlore.dev>
In-Reply-To: <100953.rc507110231@nixpkgs.nixlore.dev>
References: <100953@nixpkgs.nixlore.dev> <100953.rc507110231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100953#discussion_r507149654
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -398,24 +406,8 @@ rec {
> [...]
> -            cutUntil index ++ recurse restartAt restartAt
> -          else
> -            recurse (index + 1) startAt
> -        else
> -          cutUntil sLen;
>      in
> -      recurse 0 0;
> +      builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);

Ah hm, there is `builtins.getContext`, but it's not available in Nix 2.2 (which is what `lib/minver.nix` says). So maybe it's fine without tests for now.

If you try `"${_sep}"` you'll see that it doesn't work.
