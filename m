From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Fri, 25 Aug 2023 17:00:56 +0000
Message-ID: <249553.rc1305920706@nixpkgs.nixlore.dev>
In-Reply-To: <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.patch.d0a164bb944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1305920706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname format version;
> +    inherit (system) hash;
> +    platform = "manylinux1_${system.name}";
> +    dist = "py3";
> +    python = "py3";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  propagatedBuildInputs = [
```

otherwise things will not work

https://github.com/nomic-ai/gpt4all/blob/main/gpt4all-bindings/python/setup.py#L76
