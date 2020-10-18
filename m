From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Implement splitString using builtins.split
Date: Sun, 18 Oct 2020 13:16:51 +0000
Message-ID: <100953.rc507145731@nixpkgs.nixlore.dev>
In-Reply-To: <100953.rc507110231@nixpkgs.nixlore.dev>
References: <100953@nixpkgs.nixlore.dev> <100953.rc507110231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100953#discussion_r507145731
X-GitHub-Login: AtnNn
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

@Infinisil How would you test that the implementation keeps the context? Why use `unsafeDiscardStringContext _sep` instead of `"${_sep}"`?
