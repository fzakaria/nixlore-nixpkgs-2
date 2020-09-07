From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorboardx: fix build after upgrade to PyTorch 1.6
Date: Mon, 07 Sep 2020 16:14:35 +0000
Message-ID: <97261.rc484510365@nixpkgs.nixlore.dev>
In-Reply-To: <97261.rc484030016@nixpkgs.nixlore.dev>
References: <97261@nixpkgs.nixlore.dev> <97261.rc484030016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97261#discussion_r484510365
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -19,6 +19,12 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy protobuf six ];
>  
> +  # apparently torch API changed a bit at 1.6

Current upstream version is 2.1, somehow it doesn't have this particular test failure but has a plenty of others. Official page lists `python-3.6` and `pytorch-1.5` as being supported and tested, so maybe we're expecting to much :)

Personally, I found even `tensorboardX-1.6` more than enough for my needs, so I propose to wait for upstream to catch up with recent dependencies versions.

Maybe some important functionality is missing for someone? When it's another question.
