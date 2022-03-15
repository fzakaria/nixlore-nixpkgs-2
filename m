From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-containerregistry: init at 1.0.0
Date: Tue, 15 Mar 2022 15:08:10 +0000
Message-ID: <164249.rc827087227@nixpkgs.nixlore.dev>
In-Reply-To: <164249.patch.4faa91c07d28@nixpkgs.nixlore.dev>
References: <164249@nixpkgs.nixlore.dev> <164249.patch.4faa91c07d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164249#discussion_r827087227
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-containerregistry/default.nix b/pkgs/development/python-modules/azure-containerregistry/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, msrest
> +, msrestazure
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.0.0";
> +  pname = "azure-containerregistry";
> +  disabled = isPy27;

```suggestion
  disabled = pythonOlder "3.6";
```

see https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/containerregistry/azure-containerregistry/setup.py#L56
