From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.44.1 -> 2.49.0
Date: Thu, 20 Apr 2023 22:56:15 +0000
Message-ID: <226727.rc1173158900@nixpkgs.nixlore.dev>
In-Reply-To: <226727.patch.07f1e43b3daa@nixpkgs.nixlore.dev>
References: <226727@nixpkgs.nixlore.dev> <226727.patch.07f1e43b3daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226727#discussion_r1173158900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, msrest
> +, msrestazure
> +}:
> +
> +buildPythonPackage rec {
> +  version = "2.0.0";
> +  pname = "azure-mgmt-appcontainers";
> +  disabled = isPy27;

```suggestion
  disabled = pythonOlder "3.7";
```
https://github.com/Azure/azure-sdk-for-python/blob/main/sdk/appcontainers/azure-mgmt-appcontainers/setup.py#L54
