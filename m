From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rich: 10.16.2 -> 11.0.0
Date: Sat, 15 Jan 2022 17:27:29 +0000
Message-ID: <154858.rc785334944@nixpkgs.nixlore.dev>
In-Reply-To: <154858.patch.40f390988f07@nixpkgs.nixlore.dev>
References: <154858@nixpkgs.nixlore.dev> <154858.patch.40f390988f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154858#discussion_r785334944
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treex/default.nix b/pkgs/development/python-modules/treex/default.nix
> @@ -31,6 +31,11 @@ buildPythonPackage rec {
>      ./relax-deps.patch
>    ];
>  
> +  postPatch = ''

Note that there's already `relax-deps.patch` above that does the same for other dependencies. I have no strong preferences RE: the way to do it (= fine to use `postPatch` + `substituteInPlace`) but would like to avoid using both methods simultaneously. If you prefer `postPatch` - mind migrating the deps from the patch above and deleting the patch?
