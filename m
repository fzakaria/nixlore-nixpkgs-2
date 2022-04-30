From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Sat, 30 Apr 2022 12:12:43 +0000
Message-ID: <167556.rc862349260@nixpkgs.nixlore.dev>
In-Reply-To: <167556.rc844172270@nixpkgs.nixlore.dev>
References: <167556@nixpkgs.nixlore.dev> <167556.rc844172270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167556#discussion_r862349260
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/clang-env.patch b/pkgs/development/compilers/tinygo/clang-env.patch
> @@ -0,0 +1,47 @@
> [...]
> +--- compileopts/config.go
> ++++ compileopts/config.go
> +@@ -231,6 +231,8 @@ func (c *Config) CFlags() []string {
> + 		path, _ := c.LibcPath("picolibc")
> + 		cflags = append(cflags,
> + 			"--sysroot="+path,
> ++			"-isystem", "@libclang_inc@",
> ++			"-isystem", filepath.Join(path, "include"),

Added upstream.
