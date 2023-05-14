From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: build lldap_set_password and migration-tool
Date: Sun, 14 May 2023 12:53:00 +0000
Message-ID: <231740.rc1193141858@nixpkgs.nixlore.dev>
In-Reply-To: <231740.rc1193139329@nixpkgs.nixlore.dev>
References: <231740@nixpkgs.nixlore.dev> <231740.rc1193139329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231740#discussion_r1193141858
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -98,6 +101,10 @@ in rustPlatform.buildRustPackage (commonDerivationAttrs // {
>      substituteInPlace server/src/infra/tcp_server.rs --subst-var-by frontend '${frontend}'
>    '';
>  
> +  postInstall = ''
> +    mv $out/bin/migration-tool $out/bin/lldap_migration_tool
> +  '';

Basically reverting this commit before the next lldap update? Or will the cargoBuildFlags stay?
