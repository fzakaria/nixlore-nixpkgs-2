From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: init at 0.4.0
Date: Sun, 03 Jan 2021 02:10:47 +0000
Message-ID: <108271.rc550944635@nixpkgs.nixlore.dev>
In-Reply-To: <108271.patch.e98eb350233f@nixpkgs.nixlore.dev>
References: <108271@nixpkgs.nixlore.dev> <108271.patch.e98eb350233f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108271#discussion_r550944635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adblock/default.nix b/pkgs/development/python-modules/adblock/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    maturin build --release --manylinux off --strip
> +    runHook postBuild
> +  '';
> +
> +  # There are no rust tests
> +  doCheck = false;
> +  # python tests fail with "make sure your test modules/packages have valid Python names"
> +  doInstallCheck = false;

```suggestion
  doInstallCheck = false;
  pythonImportsCheck = [ "adblock" ];
```
