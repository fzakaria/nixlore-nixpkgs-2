From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyatome: init at 0.1.1
Date: Wed, 20 Oct 2021 11:08:55 +0000
Message-ID: <142334.rc732661791@nixpkgs.nixlore.dev>
In-Reply-To: <142334.patch.045e85bb9b7b@nixpkgs.nixlore.dev>
References: <142334@nixpkgs.nixlore.dev> <142334.patch.045e85bb9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142334#discussion_r732661791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyatome/default.nix b/pkgs/development/python-modules/pyatome/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    pname = "pyAtome";
> +    inherit version;
> +    sha256 = "7282e7ec258c69d4ddf2a5754ff07680a1ac92f9bfb478d601fd9e944fccd834";
> +  };
> +
> +  propagatedBuildInputs = [ requests simplejson fake-useragent ];
> +
> +  pythonImportsCheck = [

```suggestion
  # No tests  in PyPI tarballs
  doCheck = false;

  pythonImportsCheck = [
```

Let's see what happens: https://github.com/BaQs/pyAtome/issues/11
