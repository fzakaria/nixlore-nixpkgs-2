From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pam: Add u2f 'prompt' option
Date: Thu, 28 Apr 2022 08:46:40 +0000
Message-ID: <170260.rc860640233@nixpkgs.nixlore.dev>
In-Reply-To: <170260.rc860601849@nixpkgs.nixlore.dev>
References: <170260@nixpkgs.nixlore.dev> <170260.rc860601849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170260#discussion_r860640233
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -929,6 +929,22 @@ in
>          '';
>        };
> 
> +      prompt = mkOption {
> +        default = null;
> +        type = with types; nullOr str;
> +        description = ''
> +            Set individual prompt message for interactive mode. By setting this option, you can set a message to be shown shown by the <literal>interactive</literal> option. Note: Requires <literal>interactive</literal> to be set to <literal>true</literal>.

It may also be good to add to the pam-u2f test as is done in this PR: [origin pr](https://github.com/NixOS/nixpkgs/pull/167514)
