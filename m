From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 19:32:55 +0000
Message-ID: <177272.rc1275401811@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275401811
X-GitHub-Login: infinisil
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

Should have a test case and justification in the code for why this is necessary and safe
