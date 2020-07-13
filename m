From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Mon, 13 Jul 2020 18:22:42 +0000
Message-ID: <92997.rc453843490@nixpkgs.nixlore.dev>
In-Reply-To: <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r453843490
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2528,6 +2528,21 @@ in {
> [...]
> +  });
> +
> +  pyrealsense2WithCuda = toPythonModule (pkgs.librealsenseWithCuda.override {
> +    enablePython = true;
> +    pythonPackages = self;
> +  });
> +
> +  pyrealsense2WithoutCuda = toPythonModule (pkgs.librealsenseWithoutCuda.override {

```suggestion
  pyrealsense2 = toPythonModule (pkgs.librealsenseWithoutCuda.override {
```
