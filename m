From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Mon, 15 Jun 2020 21:11:14 +0000
Message-ID: <90115.rc440449475@nixpkgs.nixlore.dev>
In-Reply-To: <90115.rc440443916@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.rc440443916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r440449475
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -89,6 +89,11 @@ services.mysql.initialScript = pkgs.writeText "mariadb-init.sql" ''
>        When MariaDB data directory is just upgraded (not initialized), the users are not created or modified.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     <varname>services.postfix.sslCACert</varname> was replaced by <varname>services.postfix.tlsTrustedAuthorities</varname> which now defaults to system certifcate authorities.

It would also be nice to mention the fact that even if `smtpd_tls_CAFile` is no longer configured, there is no impact since this configuration was not taken into account because `smtpd_tls_ask_ccert` defaults to `no`.
