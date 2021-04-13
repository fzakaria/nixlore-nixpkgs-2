From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.weasyprint: fix failing build
Date: Tue, 13 Apr 2021 06:56:31 +0000
Message-ID: <119270.rc612177243@nixpkgs.nixlore.dev>
In-Reply-To: <119270.rc612164731@nixpkgs.nixlore.dev>
References: <119270@nixpkgs.nixlore.dev> <119270.rc612164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119270#discussion_r612177243
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -45,7 +46,13 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ cairosvg pyphen cffi cssselect lxml html5lib tinycss pygobject2 ];

I think the absence of `pygobject2` in their [pyproject.toml](https://github.com/Kozea/WeasyPrint/blob/16725609095b6839e2cf2313e84e1ff052b41a49/pyproject.toml#L13) speaks for itself and since tests are passing it should be safe to remove.
