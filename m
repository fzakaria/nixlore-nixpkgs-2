From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Wed, 30 Mar 2022 09:28:09 +0000
Message-ID: <165871.rc838326348@nixpkgs.nixlore.dev>
In-Reply-To: <165871.rc837481350@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.rc837481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r838326348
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

I see that there is no such thing yet? Should I add another PR with addition of support for `pytestCheckArgs`?

Removing the custom pytest command executed all the tests. I have verified that the integration tests won't work. So would need to add `tests/unit` somehow.
