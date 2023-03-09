From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 09 Mar 2023 13:09:43 +0000
Message-ID: <207115.rc1131006282@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1129391001@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1129391001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1131006282
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -0,0 +1,257 @@
> [...]
> +  '';
> +  nssDb = pkgs.runCommand "ipa-nssdb"
> +    {
> +      nativeBuildInputs = [ pkgs.nss.tools ];
> +    } ''
> +    mkdir -p $out
> +    < /dev/urandom tr -dc '[:print:]' | head -c 40 > $out/pwdfile ||:
> +    chmod 600 $out/pwdfile

is this supposed to be a password of some kind? then a derivation is the worst place imaginable to create it. (why else would these need `/dev/urandom`? derivations that are so purposefully non-deterministic are just plain wrong)
