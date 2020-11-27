From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 21:02:32 +0000
Message-ID: <105078.rc531785079@nixpkgs.nixlore.dev>
In-Reply-To: <105078.rc531736377@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.rc531736377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531785079
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0g9qkaygjyyxkhgx51m8hhj9inlzmynzw6l4vp7g1cflrn8g3i92";
> +  };
> +
> +  propagatedBuildInputs = [ pycryptodomex coapthon3 ];
> +
> +  # Disabling tests because they are not included in the package.
> +  doCheck = false;

I now added tests, but there were a few complications:
1. A couple of tests required special devices and one required port redirection (I disabled and commented on them).
2. Tests take a very long time. I added a `pytest` option to print out how long each individual test takes. I'm at an impasse here and would like to ask for your advice on this. Should I disable some tests? If so, which ones? Could you please take a look at the build output and look at the durations?

Edit: here are the durations on my laptop: https://gist.github.com/urbas/35395dea6ee59a04288d0d502d66494a
