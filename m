From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Tue, 16 Nov 2021 19:04:39 +0000
Message-ID: <145896.rc750578388@nixpkgs.nixlore.dev>
In-Reply-To: <145896.rc750565223@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.rc750565223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r750578388
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -ra install_dir/010editor $out
> +
> +    mkdir $out/bin
> +    ln -s $out/010editor $out/bin/010editor

The other way around. I symlinked it to `$out/bin` to make it end up in `PATH`.

I left the rest of the package untouched, that is, when using the GUI installer it will create the same directory structure. The main executable just doesn't end up in `PATH`.
