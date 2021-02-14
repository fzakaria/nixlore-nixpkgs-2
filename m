From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.httplib2: 0.18.0 -> 0.19.0
Date: Sun, 14 Feb 2021 06:30:02 +0000
Message-ID: <113022.rc575761387@nixpkgs.nixlore.dev>
In-Reply-To: <113022.rc575713132@nixpkgs.nixlore.dev>
References: <113022@nixpkgs.nixlore.dev> <113022.rc575713132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113022#discussion_r575761387
X-GitHub-Login: SuperSandro2000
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

I think generally patching this and writing a hook for it would be a bigger project because you can enable pytest-cov in quite a few places and ways. Maybe an easier approach would be to write a dummy pytest plugin which accepts all pytest-cov options and does a no-op. If it does not hurt execution time we can also include it in the packages to keep it simple.

Example we could patch it from setup.cfg like https://github.com/NixOS/nixpkgs/pull/113014/files#diff-5203d6935690aad5c62a27e9f2371bb3a7032a0cb1425adaf8439890b266ae75R25-R27 but there are other way to enable it.
