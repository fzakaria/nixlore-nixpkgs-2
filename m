From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Wed, 13 Jul 2022 16:48:43 +0000
Message-ID: <181300.rc920300910@nixpkgs.nixlore.dev>
In-Reply-To: <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.patch.30508465d5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r920300910
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "warpd";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "rvaiya";
> +    repo = "warpd";
> +    rev = "e618c26b721919a97b0fa9da89501fda271ae53d";
> +    sha256 = "yfqv+aABPSpw62BXpKXtBOp4CdmZfGSks+PojjsM/Vw=";

You would also need to add `leaveDotGit = true` so that you can pass a Make flag for [this](https://github.com/rvaiya/warpd/blob/c3878e3bf69c97aa0f79f7bdf71d13cafbe1600b/src/warpd.c#L324) as its done [here](https://github.com/rvaiya/warpd/blob/c3878e3bf69c97aa0f79f7bdf71d13cafbe1600b/Makefile#L1).
