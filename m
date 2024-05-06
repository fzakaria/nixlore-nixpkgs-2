From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixgame: init at 0.10.9
Date: Mon, 06 May 2024 10:13:33 +0000
Message-ID: <228934.rc1590804112@nixpkgs.nixlore.dev>
In-Reply-To: <228934.rc1181096056@nixpkgs.nixlore.dev>
References: <228934@nixpkgs.nixlore.dev> <228934.rc1181096056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228934#discussion_r1590804112
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lix/default.nix b/pkgs/games/lix/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    # The program loads enet at runtime so we need to set LD_LIBRARY_PATH
> +    wrapProgram $out/bin/${pname} --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ enet ]}"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    ${removeReferencesTo}/bin/remove-references-to -t ${ldc} $out/bin/${pname}

Yes, please do that.
