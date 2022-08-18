From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bucketstore: init at 0.2.2
Date: Thu, 18 Aug 2022 07:34:49 +0000
Message-ID: <187194.rc948752645@nixpkgs.nixlore.dev>
In-Reply-To: <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
References: <187194@nixpkgs.nixlore.dev> <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187194#discussion_r948752645
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00xl1wjpv7417pnsxml22ibkjxakqv96x7gpq2jya3fv7viwp1sd";
> +  };
> +
> +  propagatedBuildInputs = [ boto3 ];
> +  doCheck = false;

The repo contains [tests](https://github.com/jpetrucciani/bucketstore/tree/master/tests). Using from `fetchFromGitHub` would perhaps allow to execute them if they don't need network access. A short comment that stated why the tests are disabled would help for the future.
