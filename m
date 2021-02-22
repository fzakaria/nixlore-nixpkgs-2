From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.json-rpc: init at 1.13.0
Date: Mon, 22 Feb 2021 17:13:20 +0000
Message-ID: <114012.rc580427560@nixpkgs.nixlore.dev>
In-Reply-To: <114012.patch.38d27230e11c@nixpkgs.nixlore.dev>
References: <114012@nixpkgs.nixlore.dev> <114012.patch.38d27230e11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114012#discussion_r580427560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-rpc/default.nix b/pkgs/development/python-modules/json-rpc/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12bmblnznk174hqg2irggx4hd3cq1nczbwkpsqqzr13hbg7xpw6y";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  nativeBuildInputs = lib.lists.optional isPy27 mock;

```suggestion
  nativeBuildInputs = lib.optional isPy27 mock;
```

Also you are sure mock is only required at install phase not checkPhase?
