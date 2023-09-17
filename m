From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 17 Sep 2023 16:26:50 +0000
Message-ID: <177272.rc1328114193@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275401811@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275401811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1328114193
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -703,7 +703,7 @@ rec {
>    */
>    getName = x:
>     let
> -     parse = drv: (parseDrvName drv).name;
> +     parse = drv: (parseDrvName (unsafeDiscardStringContext drv)).name;

Continued in https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1328114168
