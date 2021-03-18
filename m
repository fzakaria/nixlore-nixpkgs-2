From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ajsonrpc: init at 1.1.0
Date: Thu, 18 Mar 2021 10:18:49 +0000
Message-ID: <116727.rc596722572@nixpkgs.nixlore.dev>
In-Reply-To: <116727.patch.256f4e77c5b4@nixpkgs.nixlore.dev>
References: <116727@nixpkgs.nixlore.dev> <116727.patch.256f4e77c5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116727#discussion_r596722572
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ajsonrpc/default.nix b/pkgs/development/python-modules/ajsonrpc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1b5r8975wdnk3qnc1qjnn4lkxmqcir3brbwnxml9ii90dnsw408a";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];

Just an additional safeguard.

```suggestion
  checkInputs = [ pytestCheckHook ];
  
  pythonImportsCheck = [ "ajsonrpc" ];
```
