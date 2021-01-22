From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 17:54:57 +0000
Message-ID: <110473.rc562804274@nixpkgs.nixlore.dev>
In-Reply-To: <110473.rc562662687@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.rc562662687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562804274
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/toolbox_glibc.patch b/pkgs/applications/virtualization/toolbox/toolbox_glibc.patch
> @@ -0,0 +1,21 @@
> [...]
> +index 74e90b1..113ef80 100644
> +--- a/src/cmd/create.go
> ++++ b/src/cmd/create.go
> +@@ -207,6 +207,8 @@ func createContainer(container, image, release string, showCommandToEnter bool)
> + 	toolboxPathEnvArg := "TOOLBOX_PATH=" + toolboxPath
> + 	toolboxPathMountArg := toolboxPath + ":/usr/bin/toolbox:ro"
> + 
> ++	glibcMountArg := "@glibc@:@glibc@:ro"

I lean towards it being an arg, just for clarity if the future patch fails to apply, incase RH does anything strange with the variable ordering.
