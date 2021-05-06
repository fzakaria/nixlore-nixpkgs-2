From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Thu, 06 May 2021 06:58:28 +0000
Message-ID: <121655.rc627134215@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc626826669@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc626826669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r627134215
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ofxparse/default.nix b/pkgs/development/python-modules/ofxparse/default.nix
> @@ -1,18 +1,22 @@
> [...]
>  , beautifulsoup4
>  , lxml
>  }:
>  
>  buildPythonPackage rec {
>    pname = "ofxparse";
> -  version = "0.20";
> +  version = "0.20-3236cf";

@sternenseemann hm ok. I don't have any idea of the cost of a fixpoint evaluation:/
However, you don't need to override the `pythonPackages` set: you could use your `ofxparse` directly in the `propagatedBuildInputs` list (i assume `ofxparse` is only a direct dependency of `ledger-autosync`).

Since this `ofxparse` package is only used for this application, i don't think it's pertinent to expose it. Currently, there is no `*-unstable` packages in the Python package set. 

@sternenseemann would you agree with this?
