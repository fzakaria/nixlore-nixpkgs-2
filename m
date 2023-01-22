From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Sun, 22 Jan 2023 19:51:25 +0000
Message-ID: <202854.rc1083533776@nixpkgs.nixlore.dev>
In-Reply-To: <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev> <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#discussion_r1083533776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    url = "https://raw.githubusercontent.com/baldurk/renderdoc/v1.1/renderdoc/api/app/renderdoc_app.h";
> +    hash = "sha256-57XwqlsbDq3GOhxiTAyn9a8TOqhX1qQnGw7z0L22ho4=";
> +  };
> +
> +  # The build system expects all these dependencies inside the external folder and
> +  # does not search for system-wide installations.
> +  # It also expects the version specified in the repository, which can be incompatible
> +  # with the version in nixpkgs (e.g. for SPIRV-Headers), so we don't want to patch in our packages.

Then we might as well fetch them via the submodules to reduce maintenance overhead.
