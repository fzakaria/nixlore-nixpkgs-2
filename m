From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Mon, 24 Apr 2023 12:01:05 +0000
Message-ID: <227916.rc1175183488@nixpkgs.nixlore.dev>
In-Reply-To: <227916.rc1175169583@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev> <227916.rc1175169583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#discussion_r1175183488
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    substituteInPlace server/src/infra/tcp_server.rs --subst-var-by frontend '${frontend}'
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight authentication server that provides an opinionated, simplified LDAP interface for authentication";
> +    homepage = "https://github.com/lldap/lldap";
> +    changelog = "https://github.com/lldap/lldap/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ gpl3 ];

Oops, yep, it has that

> [...] either version 3 of the License, or (at your option) any later version. 

section.
That's something I just blindly copied from #197362 and haven't double-checked.
Fixed it, thanks!
