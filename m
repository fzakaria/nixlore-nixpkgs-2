From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sun, 31 Jul 2022 10:22:15 +0000
Message-ID: <183717.rc933962973@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.f23a1e6a54bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r933962973
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/mysql.nix b/nixos/modules/config/mysql.nix
> @@ -0,0 +1,471 @@
> [...]
> +                "7" "ssha"
> +                "8" "sha512"
> +                "9" "sha256"
> +              ];
> +              description = ''
> +                The method to encrypt the user's password:
> +
> +                0 (or "plain") 	= No encryption. Passwords are stored in plaintext.

Indents like this won't have any effect in the resulting manpages or html manual.
It's a little bit more verbose, but I'd suggest to do it the docbook way:
```xml
<itemizedlist>
<listitem><para><literal>0</literal> (or <literal>"plain"</literal>): ...</para></listitem>
</itemizedlist>
```
