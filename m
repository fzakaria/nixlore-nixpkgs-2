From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Tue, 29 Sep 2020 20:19:37 +0000
Message-ID: <94345.rc497019380@nixpkgs.nixlore.dev>
In-Reply-To: <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev> <94345.patch.ec0f69b0a907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#discussion_r497019380
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chruby-fish/default.nix b/pkgs/development/tools/misc/chruby-fish/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "chruby-fish";
> +    rev = "v${version}";
> +    sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
> +  };
> +
> +  postInstall = ''
> +    sed -i -e '1iset CHRUBY_ROOT ${chruby}' $out/share/chruby/auto.fish
> +    sed -i -e '1iset CHRUBY_ROOT ${chruby}' $out/share/chruby/chruby.fish

I used `i` commands instead of `c` to keep original contents.
