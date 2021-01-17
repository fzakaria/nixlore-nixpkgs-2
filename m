From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: init at 1.0.1
Date: Sun, 17 Jan 2021 23:43:47 +0000
Message-ID: <105895.rc559257532@nixpkgs.nixlore.dev>
In-Reply-To: <105895.patch.6a3c77774b4c@nixpkgs.nixlore.dev>
References: <105895@nixpkgs.nixlore.dev> <105895.patch.6a3c77774b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105895#discussion_r559257532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1v385hhxy2a8vx5p0fhn0di8l4qfpb0a86j6nwsg0aw6ngb09qf1";
> +  };
> +
> +  buildInputs = [ setuptools-git ];
> +  propagatedBuildInputs = [ click colorama ];
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "click" "colorama" ];

```suggestion
  pythonImportsCheck = [ "snowmachine" ];
```

It should test the package we are building not a dependency.
