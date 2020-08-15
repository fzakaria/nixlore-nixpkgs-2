From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Sat, 15 Aug 2020 21:03:20 +0000
Message-ID: <95294.rc471033715@nixpkgs.nixlore.dev>
In-Reply-To: <95294.rc470864316@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev> <95294.rc470864316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#discussion_r471033715
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -225,16 +225,6 @@ in
>            Contents of the <filename>recovery.conf</filename> file.
>          '';
>        };
> -      superUser = mkOption {

Wow... I didn't realize the `superUser` was ~~abused~~ used like that :worried: I'm not sure I want to dig into that. I've left the option in but put a `readOnly` value of `postgres` now. Thanks for pointing that out @Ma27 ... you saved the day by mentioning that! :tada:
