From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't clobber useArray and type in {prepend,append}ToVar
Date: Wed, 18 Jan 2023 03:37:19 +0000
Message-ID: <211323.rc1073065757@nixpkgs.nixlore.dev>
In-Reply-To: <211323.rc1073065103@nixpkgs.nixlore.dev>
References: <211323@nixpkgs.nixlore.dev> <211323.rc1073065103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211323#discussion_r1073065757
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -206,8 +206,8 @@ addToSearchPath() {
>  # syntax when they switch to setting __structuredAttrs = true.
>  prependToVar() {
>      local -n nameref="$1"
> +    local useArray type

My intent is to make two local variables called `useArray` and `type`. I think I have the syntax correct.
