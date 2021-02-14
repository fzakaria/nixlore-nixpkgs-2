From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httplib2: 0.18.0 -> 0.19.0
Date: Sun, 14 Feb 2021 00:05:34 +0000
Message-ID: <113022.rc575730258@nixpkgs.nixlore.dev>
In-Reply-To: <113022.rc575713132@nixpkgs.nixlore.dev>
References: <113022@nixpkgs.nixlore.dev> <113022.rc575713132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113022#discussion_r575730258
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -1,21 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "04y2bc2yv3q84llxnafqrciqxjqpxbrd8glbnvvr16c20fwc3r4q";
>    };
>  
> -  # Needs setting up
> -  doCheck = false;
> +  postPatch = ''
> +    sed -i "/--cov/d" setup.cfg

I'm following @mweinelt's lead here. He suggested to remove it. I agree that the coverage is something that has value for the project itself but not for us.

I think that we should definitely discuss the removal of `--cov` and its friends by default.
