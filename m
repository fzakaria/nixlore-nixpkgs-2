From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Tue, 23 Mar 2021 02:46:16 +0000
Message-ID: <116570.rc599218824@nixpkgs.nixlore.dev>
In-Reply-To: <116570.rc597985657@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.rc597985657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r599218824
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exif/default.nix b/pkgs/development/python-modules/exif/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    src = fetchPypi {
> +      inherit (old) pname format;
> +      inherit version;
> +      python = "py3";
> +      sha256 = "1ra8b9rqh3ykbryqn9np03i0d42m8xcxh13by72k8q8409syqa4k";
> +    };
> +  });
> +in

Thanks for the suggestions. The main goal is an application, gphotos-sync, and the packages that I'm adding don't currently have other users in nixpkgs, but they're not specific to that application, so I think the overlay approach would be inappropriate here.

I've redone things using fetchFromGitLab/GitHub to get the full source for tests, and relaxed the version requirement so that everything is using the latest versions.
