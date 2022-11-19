From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.troposphere: init at 4.1.0
Date: Sat, 19 Nov 2022 21:48:18 +0000
Message-ID: <201803.rc1027147418@nixpkgs.nixlore.dev>
In-Reply-To: <201803.rc1026868499@nixpkgs.nixlore.dev>
References: <201803@nixpkgs.nixlore.dev> <201803.rc1026868499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201803#discussion_r1027147418
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awacs/default.nix b/pkgs/development/python-modules/awacs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    typing-extensions
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [ "test_examples" ];

I suggest using
```nix
checkPhase = ''
  ${python.interpreter} -m unittest discover
''
```
No need for `pytestCheckHook`.
