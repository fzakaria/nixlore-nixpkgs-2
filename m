From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Tue, 29 Mar 2022 13:33:13 +0000
Message-ID: <165871.rc837481350@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.441eaf829267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r837481350
X-GitHub-Login: SuperSandro2000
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

```suggestion
  preCheck = ''
    export AWS_DEFAULT_REGION=us-east-1
  '';
```
