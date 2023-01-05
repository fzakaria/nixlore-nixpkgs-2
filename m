From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Thu, 05 Jan 2023 22:46:09 +0000
Message-ID: <208939.rc1062959384@nixpkgs.nixlore.dev>
In-Reply-To: <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.patch.75003dcb45a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1062959384
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pytest -k test_after_exit.py
> +    pytest -k test_graph.py
> +    pytest -k test_markup.py
> +    pytest -k test_qinvoke.py
> +    pytest -k test_qobjref.py
> +    pytest -k test_shtools.py
> +    pytest -k test_utils.py
> +  '';

```
  pytestFlagsArray = [
    "orangecanvas/registry/tests/test_base.py"
    "orangecanvas/registry/tests/test_discovery.py"
    "orangecanvas/scheme/tests/test_annotations.py"
    "orangecanvas/scheme/tests/test_signalmanager.py"
    "orangecanvas/utils/tests/test_after_exit.py"
    "orangecanvas/utils/tests/test_graph.py"
    "orangecanvas/utils/tests/test_markup.py"
    "orangecanvas/utils/tests/test_qinvoke.py"
    "orangecanvas/utils/tests/test_qobjref.py"
    "orangecanvas/utils/tests/test_shtools.py"
    "orangecanvas/canvas/items/tests/test_utils.py"
    "orangecanvas/utils/tests/test_utils.py"
  ];
```

Otherwise you're not really using the `pytestCheckHook`, instead you're replacing the whole `checkPhase`
