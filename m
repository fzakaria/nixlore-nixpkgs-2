From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Fri, 27 Nov 2020 19:17:00 +0000
Message-ID: <105078.rc531738076@nixpkgs.nixlore.dev>
In-Reply-To: <105078.rc531736377@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev> <105078.rc531736377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#discussion_r531738076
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

Oh, I was wondering about that. Yes, there are tests in Github (just not distributed in PyPi). I thought that we should always use `fetchPypi`, so my goal was to contribute to `py-air-control` and `coapthon3`, and make sure tests are included in the PyPi distribution.

Fetching from GitHub is easier, so I'll do that first. I can always migrate back to `fetchPypi` once the tests are distributed.

I just hope their tests can run in a sandbox. :crossed_fingers: 

Edit: this might take a while :sweat_smile:
