From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildNixShellImage static PATH is too restrictive
Date: Wed, 18 Jan 2023 21:45:46 +0000
Message-ID: <211454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211454
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
We are experimenting with using `dockerTools.buildNixShellImage` to build docker images to power a CI machine powered by Jenkins. The Jenkins plugins we want to use require the availability of the `nohup` command from GNU CoreUtils using a command equivalent to this:

```
docker --rm -it test-env:latest nohup
```

For this to work, the `PATH` environment variable must be set with the path to coreutils included.

In the [nixpkgs implementation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L1074), the `PATH` is set in two stages:

1. `staticPath` is very minimal, and only points only to `bash-interactive` and to the stdenv builder.
2. The Docker `Cmd` is set to invoke bash with an RC file, that contains setup code to configure a Nix develop environment shell. As part of this process `$stdenv/setup` is invoked which adds paths to other `nativeBuildInputs` to the `PATH` environment variable.

However, the Jenkins plugin doesn't use `Cmd` to execute `nohup`. Instead, the Jenkins plugin first [loads the `PATH` value](https://github.com/jenkinsci/workflow-durable-task-step-plugin/blob/master/src/main/java/org/jenkinsci/plugins/workflow/steps/durable_task/ShellStep.java), then [attempts to run `nohup`](https://github.com/jenkinsci/durable-task-plugin/blob/master/src/main/java/org/jenkinsci/plugins/durabletask/BourneShellScript.java#L256). However, because `nohup` isn't present in `staticPath`, the Jenkins plugin fails.

To our understanding, there is no elegant way to extend the `PATH` environment variable in  `buildNixShellImage`. We think the situation could be improved with some additional arguments to add flexibility. For example, there could be an "extra packages" argument that allows users to add additional binaries to the  `staticPath`, or have a way of feeding in Docker config options including base environment variables that `staticPath` would extend.

### Notify maintainers
@infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211454
