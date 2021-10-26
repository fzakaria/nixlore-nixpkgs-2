From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmid: init at 1.7.5
Date: Tue, 26 Oct 2021 21:44:52 +0000
Message-ID: <141659.rc736945215@nixpkgs.nixlore.dev>
In-Reply-To: <141659.patch.aa52a861a0d6@nixpkgs.nixlore.dev>
References: <141659@nixpkgs.nixlore.dev> <141659.patch.aa52a861a0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141659#discussion_r736945215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ libressl libevent ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure PREFIX=$out
> +    runHook postConfigure
> +  '';

Why not use configureFlags?
