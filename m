From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Wed, 17 Jun 2020 18:37:43 +0000
Message-ID: <90115.rc441749894@nixpkgs.nixlore.dev>
In-Reply-To: <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.patch.632104e5a462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r441749894
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -474,6 +474,24 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +
> +     For more details information to enforce only trusted TLS connections see
> +     <link xlink:href="http://www.postfix.org/postconf.5.html#smtp_tls_security_level">smtp_tls_security_level</link>.
> +    </para>
> +    <para>
> +     <varname>services.postfix.tlsTrustedAuthorities</varname> won't configure <literal>smtpd_tls_CAFile</literal> by default anymore.
> +     This should not have any impact since <literal>smtpd_tls_CAFile</literal> is only relevant for servers with
> +     <literal>smtpd_tls_ask_ccert = yes</literal> which needs to enabled explicitly by config.

```suggestion
     This should not have any impact since <literal>smtpd_tls_CAFile</literal> is only relevant when
     <literal>smtpd_tls_ask_ccert = yes</literal>: the  <literal>smtpd_tls_ask_ccert</literal> configuration variable is not set by our Postfix configuration and then defaults to <literal>no</literal>.
```
