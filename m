From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Fri, 31 Jul 2020 20:08:55 +0000
Message-ID: <94345.rc463812231@nixpkgs.nixlore.dev>
In-Reply-To: <94345.rc463755604@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev> <94345.rc463755604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#discussion_r463812231
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/chruby-fish/default.nix b/pkgs/development/tools/misc/chruby-fish/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
> +  };
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "Thin wrapper around chruby to make it work with the Fish shell";
> +    homepage = "https://github.com/JeanMertz/chruby-fish";

You mean something like installing both chruby and fish automatically enables chruby-fish? I don't know how to achieve that...

With curent implementation, we can at least use chruby-fish without wrapping by

1. `nix-env --install fish chruby chruby-fish`
1. write some config like [here](https://github.com/cohei/dotfiles/blob/cf1d6cb9a20633e4646cbc983e63283d108cedf8/home/.config/fish/config.fish#L29-L31)
