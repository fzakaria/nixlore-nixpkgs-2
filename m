From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 2.8.1 -> 3.0.0
Date: Sun, 27 Sep 2020 17:58:38 +0000
Message-ID: <98959.c699666935@nixpkgs.nixlore.dev>
In-Reply-To: <98959@nixpkgs.nixlore.dev>
References: <98959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98959#issuecomment-699666935
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't actually work, I'm the maintainer of this package and have been struggling to update it to the next major version for some time now. I admittedly don't know enough about golang, despite spending some time trying to dig into this and trying to understand it.

If this isn't the right medium to ask for help please let me know. I'd really appreciate someone who knows more about golang helping me understand why this is breaking.

I get the following error when attempting to install this:

```
installing 'go-task-3.0.0'
this derivation will be built:
  /nix/store/y8fk5nszhkxc7gh7l9h5h7jg74xw3dv0-go-task-3.0.0.drv
building '/nix/store/y8fk5nszhkxc7gh7l9h5h7jg74xw3dv0-go-task-3.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/3knaxp8p7hs59yrgfkvsv6h2ksh7xk1j-source
source root is source
patching sources
configuring
building
Building subPackage ./cmd/task
internal/logger/logger.go:6:2: cannot find package "." in:
        /build/source/vendor/github.com/fatih/color
internal/templater/funcs.go:9:2: cannot find package "." in:
        /build/source/vendor/github.com/go-task/slim-sprig
internal/taskfile/read/taskfile.go:13:2: cannot find package "." in:
        /build/source/vendor/github.com/joho/godotenv
internal/status/glob.go:10:2: cannot find package "." in:
        /build/source/vendor/github.com/mattn/go-zglob
watch.go:14:2: cannot find package "." in:
        /build/source/vendor/github.com/radovskyb/watcher
cmd/task/task.go:17:2: cannot find package "." in:
        /build/source/vendor/github.com/spf13/pflag
task.go:22:2: cannot find package "." in:
        /build/source/vendor/golang.org/x/sync/errgroup
internal/taskfile/var.go:7:2: cannot find package "." in:
        /build/source/vendor/gopkg.in/yaml.v3
internal/execext/exec.go:11:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/expand
internal/execext/exec.go:12:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/interp
internal/execext/exec.go:13:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/shell
internal/execext/exec.go:14:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/syntax
error: --- Error -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-env
error: --- Error --- nix-daemon
builder for '/nix/store/y8fk5nszhkxc7gh7l9h5h7jg74xw3dv0-go-task-3.0.0.drv' failed with exit code 1; last 10 log lines:
  internal/taskfile/var.go:7:2: cannot find package "." in:
    /build/source/vendor/gopkg.in/yaml.v3
  internal/execext/exec.go:11:2: cannot find package "." in:
     /build/source/vendor/mvdan.cc/sh/v3/expand
  internal/execext/exec.go:12:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/interp
  internal/execext/exec.go:13:2: cannot find package "." in:
        /build/source/vendor/mvdan.cc/sh/v3/shell
  internal/execext/exec.go:14:2: cannot find package "." in:
         /build/source/vendor/mvdan.cc/sh/v3/syntax
``` 

Thanks in advance
