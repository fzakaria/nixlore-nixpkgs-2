From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 21:34:28 +0000
Message-ID: <237824.rc1231557627@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.6cc1b175d367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231557627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/guacamole-server/default.nix b/pkgs/servers/guacamole-server/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    patchShebangs ./src/protocols/rdp/**/*.pl
> +
> +    runHook postPatch
> +  '';
> +
> +  postInstall = ''
> +    ln -s ${freerdp}/lib/* $out/lib/
> +    wrapProgram $out/sbin/guacd --prefix LD_LIBRARY_PATH ":" $out/lib

Can we avoid setting LD_LIBRARY_PATH?
