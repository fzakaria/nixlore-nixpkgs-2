From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/acme: Features and bug fixes
Date: Sat, 11 Dec 2021 00:57:22 +0000
Message-ID: <147784.rc767064979@nixpkgs.nixlore.dev>
In-Reply-To: <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
References: <147784@nixpkgs.nixlore.dev> <147784.patch.65f1b8c6ae2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147784#discussion_r767064979
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -732,7 +717,7 @@ in {
>  
>        certs = mkOption {
>          default = { };
> -        type = with types; attrsOf (submodule certOpts);
> +        type = with types; attrsOf (submodule [ (inheritableModule false) certOpts ]);

Thanks for the update @Infinisil ! I never thought of using `inherit (function call) resultValues` before.

I don't quite follow what is happening on this line though. Comparing the diff, am I correct in saying that the attrs in both inheritableModule + certOpts are being recursively merged? No objections to this, it's a much cleaner solution to what I was doing.
