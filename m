From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Thu, 16 Nov 2023 19:48:15 +0000
Message-ID: <260064.c1815209586@nixpkgs.nixlore.dev>
In-Reply-To: <260064@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#issuecomment-1815209586
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @roberth @fionera can we reopen this MR? I am happy to work on any changes necessary to get this merged.

In our use case, we are running Docker images for Jenkins in a Kubernetes cluster.

The core issue is that the image is basically useless unless the default CMD entry point is used. Therefore...

 1. Any use-case that explicitly feeds in a command, overrides and thus destroys the default launch process bypassing the rcfile likely causing the command to fail.
 2. It is not possible to launch later commands inside an already-running container again because there is no reasonable way to source the rcfile.

In a K8s pod, Jenkins launches the container using a specified command. For build containers, typically a do-nothing keep-alive command is all that is needed e.g. `sleep infinity` or `cat`. By default neither of these is in the `PATH` without the rcfile, and will fail.

There is an ugly workaround:
```
podman run --rm -it mypkg-env /bin/sh -c 'source /nix/store/*nix-shell-rc; sleep infinity'
```
...though obviously, using a wildcard to find the `nix-shell-rc` file is isn't very satisfactory.

I think there should be a better way of entering the nix-shell environment. Would it work to move the rcfile to `/etc/bashrc`, so that it is sourced in implicitly? Or could there be a `nix-shell-env` script that would wrap `sh --rcfile nix-shell-rc $@` allowing users to enter the environment on demand?

However, even with this workaround, there is still an issue with Jenkins, because it expect to be able to run commands in already-launched containers, and it wraps them in `nohup` which it expects to find in the `PATH`. 

So if this patch were integrated, it would be possible to provide both `sleep` and `nohup` from coreutils in the `extraContents` list, but there would still be an issue with entering the environment. Still, I think it is a worthy addition, because it is often necessary to be able to add additional tooling to a Docker image - beyond what is strictly required by the build inputs of the derivation.

We tried using a simple layered image for our build process instead. This works up to a point, however issues arise with Python modules in the `nativeBuildInputs`, because these are not added to the Python path in a layered image. We  could specify the `PYTHONPATH=/lib/python3.10/site-packages:...`, however `buildNixShellImage` offers no method to add variables to the Docker environment configuration.
