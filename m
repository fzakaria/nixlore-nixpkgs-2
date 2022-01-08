From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 21:01:07 +0000
Message-ID: <154026.rc780708335@nixpkgs.nixlore.dev>
In-Reply-To: <154026.patch.e23f5501d6a0@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.patch.e23f5501d6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780708335
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "cylp" ];
> +  pytestFlagsArray = [ "-s" ];
> +
> +  preCheck = ''
> +    cd cylp/tests
> +    rm __init__.py

Why? pytest shouldn't care about this (either exact directory or .

If decide to leave:
```suggestion
pytestFlagsArray = [ ... "cylp/tests"];
preCheck = ''
  rm cylp/tests/__init__.py
'';
```
