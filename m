From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:43:56 +0000
Message-ID: <237824.rc1231966591@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231557627@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231557627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231966591
X-GitHub-Login: drupol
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

I tried without luck yet. If you remove this line, some stuff are broken.
