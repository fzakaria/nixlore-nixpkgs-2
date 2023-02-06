From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Mon, 06 Feb 2023 02:28:17 +0000
Message-ID: <213832.rc1096890066@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1096671819@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1096671819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1096890066
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/riscof/make_writeable.patch b/pkgs/development/python-modules/riscof/make_writeable.patch
> @@ -0,0 +1,25 @@
> [...]
> +index 26af62e..9d0ddbf 100644
> +--- a/riscof/cli.py
> ++++ b/riscof/cli.py
> +@@ -502,6 +502,7 @@ def setup(dutname,refname,work_dir):
> +         src = os.path.join(constants.root, "Templates/setup/model/")
> +         dest = os.path.join(cwd, dutname)
> +         distutils.dir_util.copy_tree(src, dest)
> ++        os.system(f"chmod +w -R '{dest}'")

Sounds reasonable, please add a comment to clarify this.
