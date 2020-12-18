From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsimonious: excluding unpredictable tests
Date: Fri, 18 Dec 2020 09:19:57 +0000
Message-ID: <106682.rc545698214@nixpkgs.nixlore.dev>
In-Reply-To: <106682.patch.9da0c51027b3@nixpkgs.nixlore.dev>
References: <106682@nixpkgs.nixlore.dev> <106682.patch.9da0c51027b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106682#discussion_r545698214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsimonious/default.nix b/pkgs/development/python-modules/parsimonious/default.nix
> @@ -17,6 +17,9 @@ buildPythonPackage rec {
>    checkInputs = [ nose ];
>    propagatedBuildInputs = [ six ];
>  
> +  # performance tests tend to fail sometimes
> +  checkPhase = "NOSE_EXCLUDE=test_benchmarks nosetests -s";

No good - you override the phase completely and not running hooks. How about:

```suggestion
  NOSE_EXCLUDE = "test_benchmarks";
```
