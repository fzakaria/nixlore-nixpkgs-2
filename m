From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rst2pdf: init at 0.99
Date: Sun, 09 Oct 2022 21:44:00 +0000
Message-ID: <195244.rc990844140@nixpkgs.nixlore.dev>
In-Reply-To: <195244.patch.83c8c240298b@nixpkgs.nixlore.dev>
References: <195244@nixpkgs.nixlore.dev> <195244.patch.83c8c240298b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195244#discussion_r990844140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rst2pdf/default.nix b/pkgs/development/python-modules/rst2pdf/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, pymupdf
> +, sphinx
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rst2pdf";
> +  version = "0.99";
> +

```suggestion
  format = "pyproject";
```

Format is going to become a mandatory field some time after 22.11 and using `pyproject` is preferred.

It is possible you may need to configure `nativeBuildInputs`, see https://github.com/rst2pdf/rst2pdf/blob/0.99/pyproject.toml#L1-L2
