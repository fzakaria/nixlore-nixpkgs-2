From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 13:21:16 +0000
Message-ID: <101760.rc511953387@nixpkgs.nixlore.dev>
In-Reply-To: <101760.rc511945890@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev> <101760.rc511945890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#discussion_r511953387
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -11,14 +11,20 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ mock nose ];
> -  propagatedBuildInputs = [ blessed keyring keyrings-alt lxml measurement python-dateutil requests six ];
> +  checkInputs = [ pytest mock nose ];
> +  propagatedBuildInputs = [ blessed keyring keyrings-alt lxml measurement python-dateutil requests six rich ];
> +
> +  # Integration tests require an account to be set
> +  preCheck = ''
> +    rm tests/test_integration.py

Wasn't aware of this, thanks!
