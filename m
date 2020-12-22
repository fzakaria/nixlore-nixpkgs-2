From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Tue, 22 Dec 2020 22:54:07 +0000
Message-ID: <107302.c749820877@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#issuecomment-749820877
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to add `buildxSupport` argument to `docker` package in my last commit and it seems to work as intended. This is similar in spirit to what `git` does with `sendEmailSupport` flag.

With the following in my `~/.nixpkgs/config.nix`:

```nix
{
  packageOverrides = pkgs: {
    docker = pkgs.docker.override { buildxSupport = true; };
  };
}
```

Building docker from my local copy of `nixpkgs`:

```
$ nix-env --file . --install docker
```

Produces the `docker` client binary that know to look for `docker-buildx` plugin in the right place:

* `/nix/store/33halip2fz0m844d3v1sq6mzm5lrjfic-docker-buildx-0.5.1/libexec/docker/cli-plugins/docker-buildx`

```
$ docker buildx

Usage:  docker buildx [OPTIONS] COMMAND

Build with BuildKit

Options:
      --builder string   Override the configured builder instance

Management Commands:
  imagetools  Commands to work on images in registry

Commands:
  bake        Build from a file
  build       Start a build
  create      Create a new builder instance
  du          Disk usage
  inspect     Inspect current builder instance
  ls          List builder instances
  prune       Remove build cache
  rm          Remove a builder instance
  stop        Stop builder instance
  use         Set the current builder instance
  version     Show buildx version information

Run 'docker buildx COMMAND --help' for more information on a command.
```

With the only caveat that user has to enable experimental features in `~/.docker/config.json`:

```json
{
    "experimental": "enabled"
}
```
