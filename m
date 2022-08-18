From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bucketstore: init at 0.2.2
Date: Thu, 18 Aug 2022 14:16:02 +0000
Message-ID: <187194.rc949191085@nixpkgs.nixlore.dev>
In-Reply-To: <187194.rc948752645@nixpkgs.nixlore.dev>
References: <187194@nixpkgs.nixlore.dev> <187194.rc948752645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187194#discussion_r949191085
X-GitHub-Login: jpetrucciani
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

🤦‍♂️ I don't know why but this never occurred to me that those were missing because I was using `fetchPypi` - I wanted to add them but had some small issues (that I now realize were caused by that difference). I've re-added tests!
