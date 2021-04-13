From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix failing build
Date: Tue, 13 Apr 2021 06:48:24 +0000
Message-ID: <119270.rc612172907@nixpkgs.nixlore.dev>
In-Reply-To: <119270.rc612164731@nixpkgs.nixlore.dev>
References: <119270@nixpkgs.nixlore.dev> <119270.rc612164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119270#discussion_r612172907
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -45,7 +46,13 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];

I noticed that, too, but I only found this package today when I went to find a command-line util to take a simple HTML file and convert it to PDF. It seems this package can do all sorts of things that are more complex than that so I'm a little wary of just removing it in this PR.

That said it builds fine without `pygobject2` and even at release `v45` where the package was added to nixpgs (https://github.com/NixOS/nixpkgs/pull/57377) I can't find evidence of the code making use of `pygobject2`.

So how confident are you that `pygobject2` is not needed?
