From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Tue, 01 Jun 2021 08:46:15 +0000
Message-ID: <109407.rc642906079@nixpkgs.nixlore.dev>
In-Reply-To: <109407.rc635051809@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev> <109407.rc635051809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#discussion_r642906079
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -389,4 +389,17 @@ rec {
> [...]
> +     Example:
> +       optionalBroken true "message"
> +       => "message"
> +       optionalBroken false "message"
> +       => false
> +  */
> +  optionalBroken = cond: because:
> +    if cond then because else false;

Using `optionalString` is possible, but I tried to avoid a second `not broken` value (`false` and `""`) and `optionalBroken` was my workaround.

But I admit, using `optionalString` would remove the need for a new `lib` function and perform the same task.
