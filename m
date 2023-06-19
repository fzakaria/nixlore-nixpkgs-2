From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Mon, 19 Jun 2023 07:15:19 +0000
Message-ID: <237824.rc1233623130@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231557627@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231557627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1233623130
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

I also tried, this simply doesn't work, especially when using the RDP protocol.
