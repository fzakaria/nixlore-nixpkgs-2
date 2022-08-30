From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:04:38 +0000
Message-ID: <188272.rc958454775@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958454775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/symlink/symlink.go b/pkgs/build-support/go/gomod2nix/symlink/symlink.go
> @@ -0,0 +1,103 @@
> [...]
> +
> +			vendorDir := filepath.Join("vendor", filepath.Dir(path))
> +			if err := os.MkdirAll(vendorDir, 0755); err != nil {
> +				panic(err)
> +			}
> +
> +			if _, err := os.Stat(filepath.Join("vendor", path)); err == nil {
> +				files, err := ioutil.ReadDir(src)

iotuils.ReadDir is also deprecated and replaced by os.ReadDir which returns a slightly different type.

https://pkg.go.dev/io/ioutil#example-ReadFile
```
Deprecated: As of Go 1.16, os.ReadDir is a more efficient and correct choice: it returns a list of fs.DirEntry instead of fs.FileInfo, and it returns partial results in the case of an error midway through reading a directory.
```
