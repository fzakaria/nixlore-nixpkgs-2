From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99.3
Date: Mon, 12 Dec 2022 13:14:58 +0000
Message-ID: <203904.rc1045814596@nixpkgs.nixlore.dev>
In-Reply-To: <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
References: <203904@nixpkgs.nixlore.dev> <203904.patch.d8c8e9abb733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203904#discussion_r1045814596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/glibc.patch b/pkgs/applications/virtualization/toolbox/glibc.patch
> @@ -0,0 +1,21 @@
> [...]
> + 	var runtimeDirectory string
> + 	var xdgRuntimeDirEnv []string
> + 
> +@@ -423,6 +425,7 @@ func createContainer(container, image, release string, showCommandToEnter bool)
> + 		"--volume", toolboxPathMountArg,
> + 		"--volume", usrMountArg,
> + 		"--volume", runtimeDirectoryMountArg,
> ++		"--volume", glibcMountArg,

We could inline this
