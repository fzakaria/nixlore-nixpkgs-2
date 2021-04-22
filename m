From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 18:35:41 +0000
Message-ID: <120009.rc618648417@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617729298@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617729298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618648417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    typecode-libmagic
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkPhase = ''

That happens in the `pythonImportsCheckPhase`, so we can set `$HOME` in another phase like `postInstall` and add a comment as to why.
To solve this problem completely, we should introduce `prePythonImportsCheck` or something. Alternatively, `pythonImportsCheck` should be executed after `pytestCheckPhase`.
cc @jonringer @FRidh
