From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 07:15:55 +0000
Message-ID: <181300.rc921882035@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r921882035
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rvaiya";
> +    repo = "warpd";
> +    rev = "v${version}";
> +    sha256 = "yfqv+aABPSpw62BXpKXtBOp4CdmZfGSks+PojjsM/Vw=";
> +    leaveDotGit = true;
> +  };
> +

You forgot about [this](https://github.com/rvaiya/warpd/blob/c3878e3bf69c97aa0f79f7bdf71d13cafbe1600b/Makefile#L1).
```suggestion
nativeBuildInputs = [ git ];
```
Or you can look in the repository on how to implement this with `postFetch`.
