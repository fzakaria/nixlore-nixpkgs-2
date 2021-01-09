From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Sat, 09 Jan 2021 14:36:47 +0000
Message-ID: <107028.rc554434073@nixpkgs.nixlore.dev>
In-Reply-To: <107028.rc550991017@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.rc550991017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r554434073
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    };
> +
> +    doCheck = false;
> +  };
> +
> +  python = pkgs.python3.buildEnv.override {
> +    extraLibs = [ dpath ];
> +  };

I don't think you need this buildEnv at all. Add runtime python dependencies like dpath to propagatedBuildInputs.
Anyway, python is at `python3Packages.python` so buildEnv is at `python3Packages.python.buildEnv` I think.
