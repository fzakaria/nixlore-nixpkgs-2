From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstream: init at 6.3.5
Date: Wed, 09 Mar 2022 16:41:59 +0000
Message-ID: <162743.rc822858005@nixpkgs.nixlore.dev>
In-Reply-To: <162743.rc819472613@nixpkgs.nixlore.dev>
References: <162743@nixpkgs.nixlore.dev> <162743.rc819472613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162743#discussion_r822858005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "nfstream";
> +  version = "6.3.5";
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    format = "wheel";

Thats really one error. We have ndpi 4.2 and for that to work you need some commits from https://github.com/nfstream/nfstream/commits/master. I would suggest to try fetching the latest commit from master and see if that works.

Also in pythonPackages you are not allowed to input python*Packages.
