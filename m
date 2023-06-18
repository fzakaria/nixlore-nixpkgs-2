From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.torchtext: init at 0.11.2
Date: Sun, 18 Jun 2023 13:31:52 +0000
Message-ID: <160207.rc1233293960@nixpkgs.nixlore.dev>
In-Reply-To: <160207.patch.c96132b4a0df@nixpkgs.nixlore.dev>
References: <160207@nixpkgs.nixlore.dev> <160207.patch.c96132b4a0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160207#discussion_r1233293960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtext/default.nix b/pkgs/development/python-modules/torchtext/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pythonImportsCheck = [ "torchtext" ];
> +
> +  meta = {
> +    homepage = https://pytorch.org;
> +    description = "Data loaders and abstractions for text and NLP";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ ];
> +    broken = true; # FIXME: tests can't find the torchtext._torchtext module generated via pybind11

Try setting PYTHONPATH to $out/${python}.sitePackages
