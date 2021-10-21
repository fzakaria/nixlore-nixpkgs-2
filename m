From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Thu, 21 Oct 2021 20:16:27 +0000
Message-ID: <141794.rc734015329@nixpkgs.nixlore.dev>
In-Reply-To: <141794.rc734013876@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev> <141794.rc734013876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#discussion_r734015329
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9783,16 +9783,16 @@ in {
> [...]
>        withGtk2 = false;
>        withWebKit = true;
>      };
>    };
>  
> -  wxPython_4_1 = callPackage ../development/python-modules/wxPython/4.1.nix {
> -    wxGTK = pkgs.wxGTK31.override {
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {

wxPython was locked to some ancient version. By removing the Python2 packages it allowed wxPython to refer to latest. Then, I had to alias or rename wxPython_4_1. I first tried to alias, but had an issue, so I went with rename instead.
