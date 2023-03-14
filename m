From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings: Prevent paths as inputs in some functions
Date: Tue, 14 Mar 2023 22:10:40 +0000
Message-ID: <221204.rc1136274545@nixpkgs.nixlore.dev>
In-Reply-To: <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
References: <221204@nixpkgs.nixlore.dev> <221204.patch.61012f6daf61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221204#discussion_r1136274545
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -258,7 +268,10 @@ rec {
>      let
>        lenContent = stringLength content;
>        lenSuffix = stringLength suffix;
> -    in lenContent >= lenSuffix &&
> +    in
> +    if isPath suffix then throw ''
> +      lib.strings.hasSuffix: The first argument (${toString suffix}) is a path, which is not supported''

See `hasPrefix` comments.
