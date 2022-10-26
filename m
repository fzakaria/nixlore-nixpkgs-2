From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/postgresql: correct manual
Date: Wed, 26 Oct 2022 12:53:39 +0000
Message-ID: <160380.rc1005639238@nixpkgs.nixlore.dev>
In-Reply-To: <160380.patch.af5f4b4958c8@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev> <160380.patch.af5f4b4958c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380#discussion_r1005639238
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -26,7 +26,8 @@
>  <xref linkend="opt-services.postgresql.enable"/> = true;
>  <xref linkend="opt-services.postgresql.package"/> = pkgs.postgresql_11;
>  </programlisting>
> -   Note that you are required to specify the desired version of PostgreSQL (e.g. <literal>pkgs.postgresql_11</literal>). Since upgrading your PostgreSQL version requires a database dump and reload (see below), NixOS cannot provide a default value for <xref linkend="opt-services.postgresql.package"/> such as the most recent release of PostgreSQL.
> +   Note that unless specified manually, the version of PostgreSQL is tied to <link xlink:href="options.html#opt-system.stateVersion">stateVersion</link>. Since upgrading your PostgreSQL version requires a database dump and reload (see below), NixOS cannot update <xref linkend="opt-services.postgresql.package"/> automatically to the most recent release of PostgreSQL.

Also please use either `<xref linkend="opt-system.stateVersion"/>`, or `<link xlink:href="#opt-system.stateVersion">stateVersion</link>` so that the documentation system checks the link for consistency.
