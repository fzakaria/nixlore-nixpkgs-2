From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: unbreak via downgrade to 2.38
Date: Tue, 31 May 2022 10:53:39 +0000
Message-ID: <175582.rc885493578@nixpkgs.nixlore.dev>
In-Reply-To: <175582.patch.0bbe2a7fc9df@nixpkgs.nixlore.dev>
References: <175582@nixpkgs.nixlore.dev> <175582.patch.0bbe2a7fc9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175582#discussion_r885493578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2550,8 +2550,8 @@ self: super: {
>  
>    # attoparsec bump is on v2 branch, but not released yet
>    irc-core = assert super.irc-core.version == "2.10"; doJailbreak super.irc-core;
> -  glirc = assert super.irc-core.version == "2.10"; doJailbreak super.glirc;
> -  hookup = assert super.irc-core.version == "2.10"; doJailbreak super.hookup;
> +  # glirc 2.39 is broken, downgraded to 2.38 to unbreak
> +  glirc = assert super.irc-core.version == "2.10"; doJailbreak (markUnbroken super.glirc);

`markUnbroken` can be dropped now. Not sure if the jailbreaks are still necessary (probably?).
