From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 16:26:56 +0000
Message-ID: <236675.rc1223291589@nixpkgs.nixlore.dev>
In-Reply-To: <236675.rc1223254659@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.rc1223254659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1223291589
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +
> +  mesonBuildType = "release";
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    cmake

nice catch, cmake was used to find llvm dependency, however looks like pkg-config is sufficient.
