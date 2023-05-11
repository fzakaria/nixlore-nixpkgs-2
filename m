From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: frontend: replace vendor download with wasm build from source
Date: Thu, 11 May 2023 15:45:57 +0000
Message-ID: <231272.rc1191379055@nixpkgs.nixlore.dev>
In-Reply-To: <231272.rc1191334521@nixpkgs.nixlore.dev>
References: <231272@nixpkgs.nixlore.dev> <231272.rc1191334521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231272#discussion_r1191379055
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -1,68 +1,115 @@
> [...]
> -    url = "https://github.com/lldap/lldap/releases/download/v${lldap.version}/amd64-lldap.tar.gz";
> -    hash = "sha256-/Ml4L5Gxpnmt1pLSiLNuxtzQYjTCatsVe/hE+Btl8BI=";
> -    name = "lldap-frontend-${lldap.version}";
> -    postFetch = ''
> -      mv $out $TMPDIR/extracted
> -      mv $TMPDIR/extracted/app $out
> +
> +  ## version of wasm-opt, with https://github.com/rustwasm/wasm-pack/pull/1257 backported

the more you know ...
