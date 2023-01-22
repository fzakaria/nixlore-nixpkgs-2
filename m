From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: 3.7.3 -> 3.7.4
Date: Sun, 22 Jan 2023 08:58:18 +0000
Message-ID: <212055.rc1083414853@nixpkgs.nixlore.dev>
In-Reply-To: <212055.patch.9bc59980ab7c@nixpkgs.nixlore.dev>
References: <212055@nixpkgs.nixlore.dev> <212055.patch.9bc59980ab7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212055#discussion_r1083414853
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
> @@ -104,7 +103,22 @@ in stdenv.mkDerivation rec {
>        --prefix PATH ":" ${lib.makeBinPath [ coreutils findutils gnugrep gawk gnused ]}
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) postfix postfix-raise-smtpd-tls-security-level; };
> +  passthru = {
> +    tests = { inherit (nixosTests) postfix postfix-raise-smtpd-tls-security-level; };
> +
> +    updateScript = writeScript "update-postfix" ''

Leaving the update-script as a separate file is more readable IMO.
