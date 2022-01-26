From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: init at 0.14.1
Date: Wed, 26 Jan 2022 08:56:45 +0000
Message-ID: <156694.rc792423326@nixpkgs.nixlore.dev>
In-Reply-To: <156694.rc791738236@nixpkgs.nixlore.dev>
References: <156694@nixpkgs.nixlore.dev> <156694.rc791738236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156694#discussion_r792423326
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/talosctl/default.nix b/pkgs/applications/networking/cluster/talosctl/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "talos";
> +    rev = "v${version}";
> +    sha256 = "sha256-JeZ+Q6LTDJtoxfu4mJNc3wv3Y6OPcIUvgnozj9mWwLw=";
> +  };
> +
> +  vendorSha256 = "sha256-ujbEWvcNJJOUegVgAGEPwYF02TiqD1lZELvqc/Gmb4A=";
> +
> +  # look for GO_LDFLAGS getting set in the Makefile

Nope. I looked at the makefile, even a make `local-talosctl` will invoke `target-talosctl`, which will invoke `BUILD`, which is `docker buildx build`.

It'll probably be more effort to maintain a Makefile patch that undoes all the docker wrapping to use the go compiler in $PATH, inside the sandbox.
