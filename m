From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Tue, 29 Mar 2022 13:43:53 +0000
Message-ID: <165871.rc837494247@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc837481350@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc837481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r837494247
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqldb/default.nix b/pkgs/development/python-modules/pyqldb/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  propagatedBuildInputs = [ boto3 amazon-ion ionhash ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  pytestCheckPhase = ''
> +    export AWS_DEFAULT_REGION=us-east-1
> +    pytest tests/unit
> +  '';

They have both unit and integration tests, I’m guessing we need to avoid the integration tests.

https://github.com/awslabs/amazon-qldb-driver-python/tree/master/tests

Also if I remember correctly, when I didn’t specify the `pytest` command it didn’t execute the tests, but will test and verify again. Not sure why
