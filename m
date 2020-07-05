From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sun, 05 Jul 2020 15:57:19 +0000
Message-ID: <92339.rc449892296@nixpkgs.nixlore.dev>
In-Reply-To: <92339.rc449886495@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev> <92339.rc449886495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#discussion_r449892296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3442,6 +3442,8 @@ in
>  
>    feedreader = callPackage ../applications/networking/feedreaders/feedreader {};
>  
> +  feeds = callPackage ../applications/networking/feedreaders/feeds {};

There are sometimes conflicts between normal packages and python packages. You would want to use `pkgconfig` or `meson` from `all-package.nix` but you would get the python package with the same name. (`pkg-config` now has a different name but the legacy alias still conflicts.) And when https://pypi.org/project/cmake/ is packaged, your package breaks.
