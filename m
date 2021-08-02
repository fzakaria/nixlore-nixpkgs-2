From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Mon, 02 Aug 2021 07:15:56 +0000
Message-ID: <131275.rc680709675@nixpkgs.nixlore.dev>
In-Reply-To: <131275.rc676027783@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.rc676027783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r680709675
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "telegram-cli";
> +  version = "20200106";
> +
> +  src = fetchFromGitHub {
> +    owner = "kenorb-contrib";
> +    repo = "tg";
> +    rev = "e63c9ddcf391de7f131c5d0849713b2fe14fef11";

> It works for me.

Maybe you haven't clean-up the sha256. Could you test removing the sha256 field and trying again? It still errors here. And I don't know why...

```
> From https://github.com/kenorb-contrib/tg
       >  * tag               20200106   -> FETCH_HEAD
       > fatal: Not a valid object name 20200106
       > Unrecognized git object type:
       > Unable to checkout 20200106 from https://github.com/kenorb-contrib/tg.git.
```

Also, can you paste this part of your code? I might have something slightly different.
