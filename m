From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: limit concurrent certificate generations
Date: Fri, 21 Jul 2023 13:43:34 +0000
Message-ID: <244511.rc1270693887@nixpkgs.nixlore.dev>
In-Reply-To: <244511.rc1270233809@nixpkgs.nixlore.dev>
References: <244511@nixpkgs.nixlore.dev> <244511.rc1270233809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244511#discussion_r1270693887
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -257,6 +292,12 @@ let
>        # minica will output to a folder sharing the name of the first domain
>        # in the list, which will be ${data.domain}
>        script = ''
> +        ${optionalString (!isNull(lockfileName)) ''
> +          # wrap whole script in a subshell, lock releases after subshell exit
> +          (

Locks similarly arcane, but in the end appears to be cleaner indeed, thanks. Integrated this.
