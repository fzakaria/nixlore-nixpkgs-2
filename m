From: "nitsky" <nitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Mon, 12 Jul 2021 19:13:58 +0000
Message-ID: <128889.rc668188722@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664159695@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664159695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r668188722
X-GitHub-Login: nitsky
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

I updated this PR to use 0.9.2, released in the last few hours, and deleted this symlink.
