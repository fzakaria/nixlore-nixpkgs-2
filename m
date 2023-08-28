From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bililiverecorder: init at 2.6.3
Date: Mon, 28 Aug 2023 13:21:13 +0000
Message-ID: <250557.rc1307418379@nixpkgs.nixlore.dev>
In-Reply-To: <250557.patch.553f5ac2c8a5@nixpkgs.nixlore.dev>
References: <250557@nixpkgs.nixlore.dev> <250557.patch.553f5ac2c8a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250557#discussion_r1307418379
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.

nit: might be better to use `install` here
