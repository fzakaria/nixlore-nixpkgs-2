From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:40:19 +0000
Message-ID: <110473.rc562636693@nixpkgs.nixlore.dev>
In-Reply-To: <110473.rc562636184@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.rc562636184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562636693
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/toolbox_paths.patch b/pkgs/applications/virtualization/toolbox/toolbox_paths.patch
> @@ -0,0 +1,44 @@
> [...]
> +-		logrus.Debug("/mnt is a symbolic link to /var/mnt")
> +-		mntLink = []string{"--mnt-link"}
> +-	} else {
> +-		mntMount = []string{"--volume", "/mnt:/mnt:rslave"}
> +-	}
> ++	if utils.PathExists("/mnt") {
> ++    mntPath, _ := filepath.EvalSymlinks("/mnt")
> ++    if mntPath == "/var/mnt" {

I can try, the other one closes an open non-nixos issue. This one is specific to nix.
