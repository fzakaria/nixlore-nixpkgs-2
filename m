From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 14:59:01 +0000
Message-ID: <246489.rc1280774684@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280525426@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280525426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280774684
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +    pyyaml
> +    regex
> +  ];
> +
> +  pythonImportsCheck = [ "txtai" ];
> +
> +  # some tests hang forever
> +  doCheck = false;

Thanks for the suggestion, it doesn't look like nix liked that

```
> Executing pytestCheckPhase
       > ============================= test session starts =============================
=
       > platform darwin -- Python 3.10.12, pytest-7.2.1, pluggy-1.0.0 -- /nix/store/j7l
vji2dg1bkr7j8das3fak85hbxjzpx-python3-3.10.12/bin/python3.10
       > cachedir: .pytest_cache
       > rootdir: /private/tmp/nix-build-python3.10-txtai-5.5.1.drv-0/source
       > plugins: anyio-3.7.0
       > collected 0 items
       >
       > ============================ no tests ran in 0.04s =============================
       ```
