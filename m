From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 13:09:55 +0000
Message-ID: <101760.rc511945890@nixpkgs.nixlore.dev>
In-Reply-To: <101760.patch.7cea8833ebe5@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev> <101760.patch.7cea8833ebe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#discussion_r511945890
X-GitHub-Login: SuperSandro2000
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

Can you disable the test with:
```
  disabledTests = [ "test_integration" ];
```

You might need to set ``checkInputs = [ pytestCheckHook ];``

See https://github.com/NixOS/nixpkgs/blob/fa21e8c1bb8b785c042ff0c111d0f684a8d1305b/pkgs/development/python-modules/arpeggio/default.nix#L26
