From: "nitsky" <nitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Tue, 06 Jul 2021 15:14:27 +0000
Message-ID: <128889.rc664649078@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664159695@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664159695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r664649078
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

@SCOTT-HAMILTON said:

> You should also probably add a symbolic link of $out/lib/mold/mold-wrapper.so to $out/bin because of https://github.com/rui314/mold/blob/9a09c777d9460ebe7eb498d1cc0327915f8bbcdc/subprocess.cc#L271
