From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.1.35 -> 2.2.1
Date: Sat, 08 May 2021 20:52:25 +0000
Message-ID: <121643.rc628795273@nixpkgs.nixlore.dev>
In-Reply-To: <121643.rc628785109@nixpkgs.nixlore.dev>
References: <121643@nixpkgs.nixlore.dev> <121643.rc628785109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121643#discussion_r628795273
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  postPatch = ''
> +    export PATH="${gcc10}/bin:$PATH"
> +  '';
> +
> +  # Unable to import test module
> +  doCheck = false;

Possibly. The `test` dir is a module itself and referenced as such, but for some reason an `ImportError` is thrown when it attempts to import it.
