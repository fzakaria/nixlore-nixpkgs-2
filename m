From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: cleanup
Date: Mon, 29 Aug 2022 13:14:48 +0000
Message-ID: <187653.rc957311693@nixpkgs.nixlore.dev>
In-Reply-To: <187653.rc957202588@nixpkgs.nixlore.dev>
References: <187653@nixpkgs.nixlore.dev> <187653.rc957202588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187653#discussion_r957311693
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -80,7 +80,11 @@ in buildFHSUserEnv rec {
>      ln --symbolic --relative --target-directory ./bin $EXECUTABLES
>    '';
>  
> +  # LD_PRELOAD fixes issues that cause memory corruption and crashes in certain containerized environments

It's pretty much any container (I experienced it on LXC in Proxmox), and allegedly due to the licensing system having a buggy codepath handling the virtual network interfaces. The symptom is obvious: any of the `quartus_*` tools will die almost immediately complaining about memory corruption when they try to acquire a license to do real work (i.e. they will display the help fine, but not much more). If a basic design can be synthesized, then everything is working.

I would confirm by removing the LD_PRELOAD from this version, making sure it's broken in the container, then upgrading it and seeing if it's fixed.
