From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sjcl: init at 0.2.1
Date: Fri, 22 Apr 2022 18:51:22 +0000
Message-ID: <167951.rc856491129@nixpkgs.nixlore.dev>
In-Reply-To: <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
References: <167951@nixpkgs.nixlore.dev> <167951.patch.9a437e6b753e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167951#discussion_r856491129
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "3761ba01f9f049eaa2f67516054b7bfb2e27fe8bc7c9c630da7168fba58f0c57";
> +  };
> +
> +  propagatedBuildInputs = [ pycrypto ];
> +
> +  doCheck = false;
> +

```suggestion

  pythonImportsCheck = [
    "sjcl"
  ];
  
```

We also try to impor the modules that are documented, since it is another way to verify the package works.
