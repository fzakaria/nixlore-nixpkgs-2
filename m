From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Tue, 10 Oct 2023 02:35:59 +0000
Message-ID: <240973.rc1351219815@nixpkgs.nixlore.dev>
In-Reply-To: <240973.rc1350576486@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev> <240973.rc1350576486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973#discussion_r1351219815
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8152-udev-rules/default.nix b/pkgs/os-specific/linux/r8152-udev-rules/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wget";
> +    repo = "realtek-r8152-linux";
> +    rev = "v2.16.3.20221209";
> +    sha256 = "sha256-RaYuprQFbWAy8CtSZOau0Qlo3jtZnE1AhHBgzASopSA=";
> +  };
> +  dontBuild = true;
> +  dontConfigure = true;

We're not building the kernel module, just using the udev rules. Taking this out will build the out-of-tree kernel module.
