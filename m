From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3ipc-autotiling: init at d521cd6
Date: Sun, 21 Jun 2020 20:57:13 +0000
Message-ID: <91244.rc443256117@nixpkgs.nixlore.dev>
In-Reply-To: <91244.patch.d7f9dbfa5197@nixpkgs.nixlore.dev>
References: <91244@nixpkgs.nixlore.dev> <91244.patch.d7f9dbfa5197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91244#discussion_r443256117
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix b/pkgs/applications/window-managers/i3/i3ipc-autotiling.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +   dontBuild = true;
> +   doCheck = false;
> +   installPhase = ''
> +    mkdir -p "$out/bin"
> +    cp autotiling.py "$out/bin/autotiling"'';
> +   postInstall = ''
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/${pname}-python-interpreter

i3ipc-autotiling-python-interpreter is a strange naming for the executable. Also are you sure the wrapping does not happen automatically by the magic of buildPythonPackage ?
