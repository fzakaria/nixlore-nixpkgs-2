From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Tue, 16 Jun 2020 19:38:52 +0000
Message-ID: <90115.rc441096690@nixpkgs.nixlore.dev>
In-Reply-To: <90115.rc440443916@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.rc440443916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r441096690
X-GitHub-Login: asbachb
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

@nlewo moved section, added
> services.postfix.tlsTrustedAuthorities won't configure smtpd_tls_CAFile by default anymore. This should not have any impact since smtpd_tls_CAFile is only relevant for servers with smtpd_tls_ask_ccert = yes which needs to enabled explicitly by config.

@Mic92 added
> This enables postfix to validate TLS certificates for outgoing smtp connections by default. This should not have any implications since most servers are running in opportunistic TLS mode which allows untrusted TLS connections to smtp servers.
For more details information to enforce only trusted TLS connections see [smtp_tls_security_level](http://www.postfix.org/postconf.5.html#smtp_tls_security_level).
