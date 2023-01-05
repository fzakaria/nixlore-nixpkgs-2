From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Thu, 05 Jan 2023 23:20:55 +0000
Message-ID: <208939.rc1062976299@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1062976299
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # FIXME Cannot get `test_qeventloop.py` to work, perhaps due to bad OS detection in test
> +  # https://github.com/CabbageDevelopment/qasync/blob/master/tests/test_qeventloop.py
> +  checkPhase = ''
> +    pytest -k 'test_qthreadexec.py'

```
pytestFlagsArray = [
  "tests/test_qthreadexec.py"
];
```
