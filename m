From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Fix apparmor syntax error
Date: Sat, 11 Dec 2021 17:25:22 +0000
Message-ID: <146937.rc767175327@nixpkgs.nixlore.dev>
In-Reply-To: <146937.rc757797771@nixpkgs.nixlore.dev>
References: <146937@nixpkgs.nixlore.dev> <146937.rc757797771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146937#discussion_r767175327
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1011,7 +1011,7 @@ in
>        in
>        lib.concatMapStringsSep "\n"
>          (name: "r ${config.environment.etc."pam.d/${name}".source},")
> -        (attrNames config.security.pam.services) +
> +        (attrNames config.security.pam.services) + "\n" +

Agreed! I have amended my change and also rebased off latest master.
