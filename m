From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Thu, 05 Jan 2023 12:06:26 +0000
Message-ID: <198459.rc1062403751@nixpkgs.nixlore.dev>
In-Reply-To: <198459.rc1061766842@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.rc1061766842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1062403751
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "enzet";
> +    repo = pname;
> +    rev = version;
> +    sha512 = "sha512-VtdsI6ATIWoksLzUQGEVlcIjQ9ADrBQwfmUPPHI/DHRcC8yKKiiiKuSxF5mOphKIyWVCL065iMdnzRCccI8QLg==";
> +  };
> +
> +  doCheck = false;

I currently can't figure out a way to elegantly do that, as the failure occurred not in a test, but in the loading of the tests. This is due to code only being used in building the documentation using an obscure library called "moire".
