From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: fix toPretty throwing on (partially applied) builtins
Date: Sun, 31 Jan 2021 14:26:52 +0000
Message-ID: <111469.rc567433988@nixpkgs.nixlore.dev>
In-Reply-To: <111469.patch.d9a7d03da8c5@nixpkgs.nixlore.dev>
References: <111469@nixpkgs.nixlore.dev> <111469.patch.d9a7d03da8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111469#discussion_r567433988
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -236,12 +236,14 @@ rec {
>          + libStr.concatMapStringsSep introSpace (go (indent + "  ")) v
>          + outroSpace + "]"
>      else if isFunction v then
> -      let fna = lib.functionArgs v;
> +      # builtins.functionArgs throws in case of curried functions

s/curried functions/partially applied builtins/
