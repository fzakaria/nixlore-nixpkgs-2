From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: 0.6.3 -> 0.7.0
Date: Tue, 30 May 2023 09:33:57 +0000
Message-ID: <234930.rc1210007905@nixpkgs.nixlore.dev>
In-Reply-To: <234930.rc1209995752@nixpkgs.nixlore.dev>
References: <234930@nixpkgs.nixlore.dev> <234930.rc1209995752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234930#discussion_r1210007905
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -335,12 +335,13 @@ in {
>        };
>  
>        secrets = lib.mkOption {
> -        type = lib.types.path;
> +        type = with types; listOf path;

Then I'd prefer going with the list (because that way you can pull in multiple secrets, possibly from different encryption groups or so on) and just let the error message speak for itself.
