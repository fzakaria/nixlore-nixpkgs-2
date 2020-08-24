From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 12:11:48 +0000
Message-ID: <95863.rc475554122@nixpkgs.nixlore.dev>
In-Reply-To: <95863.rc475544656@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.rc475544656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475554122
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/pylode/default.nix b/pkgs/misc/pylode/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = version;
> +    sha256 = "01a6b916r32irnllfr0rxz2mn9v6xn94lrgjdb8dhkki9ninqddy";
> +  };
> +
> +  # Waiting for argparse to be removed in requirements.txt from upstream package
> +  postPatch = ''
> +    substituteInPlace requirements.txt --replace "argparse" ""
> +  '';

Yes it actually fails if I leave `argparse` in the requirements
