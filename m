From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Fri, 20 May 2022 13:14:25 +0000
Message-ID: <173140.rc878131474@nixpkgs.nixlore.dev>
In-Reply-To: <173140.rc877310439@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.rc877310439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r878131474
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "2.6.1";
> +  format = "setuptools";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Parquery";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

but why not use the `refs/tags` prefix? This way it is more explicit in the (unlikely) event a branch will be named like the tag in the future
