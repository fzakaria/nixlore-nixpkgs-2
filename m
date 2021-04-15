From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 23:09:22 +0000
Message-ID: <119573.rc614450463@nixpkgs.nixlore.dev>
In-Reply-To: <119573.rc614403443@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.rc614403443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614450463
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3nvml/default.nix b/pkgs/development/python-modules/py3nvml/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jyplsmj85alwzypnd1iy40hg88p6zv6aw80lamq2sqkay5nqhcq";
> +  };
> +
> +  buildInputs = [ xmltodict ];
> +

I've decided to take this out of this PR and I'll create another one for that package since this requires `libnvidia-ml.so` which is in `linuxPackages.nvidia_x11` and some other stuff. Also, I'm not sure if the build server has an Nvidia GPU.
