From: "rui314" <rui314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Sun, 11 Jul 2021 15:18:30 +0000
Message-ID: <128889.rc667496713@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664159695@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664159695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r667496713
X-GitHub-Login: rui314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  preInstall = ''
> +    mkdir -p $out $out/bin $out/share/man/man1
> +  '';
> +
> +  postInstall = ''
> +    ln -s "$out/lib/mold/mold-wrapper.so" "$out/bin/mold-wrapper.so";

You can remove a symlink in 0.9.2, as mold installed as $out/bin/mold checks if $out/lib/mold-wrapper.so exists whatever $bin is. But 0.9.1 unfortunately tries to do that only if $bin is /usr or /usr/local. So, I think we need it for now.
