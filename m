From: "zagy" <zagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitlab-runner.services.<name>.preBuildScript not usable for container runners
Date: Fri, 03 Feb 2023 08:32:55 +0000
Message-ID: <214323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214323
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `services.gitlab-runner.services.<name>.preBuildScript` is defined as `null or path`.

The option defines the *commands* to be executed before the build itself, not a path to a script. From the gitlab-runner docs:

> pre_build_script: Commands to be executed on the runner before executing the build. To insert multiple commands, use a (triple-quoted) multi-line string or \n character.

The problem becomes clear when the build is run in a container (e.g. docker): the commands are run *inside* the container which has no access to the nix store where the `preBuildScript` is written to. The error is e.g.
```
/bin/bash: line 129: /nix/store/13is9j57jrc177rb9268lyaaigmsq2bx-gitlab-runner-docker-dind-pre-build: No such file or directory
```
FTR: A workaround  is `registrationFlags = [ "--pre-build-script 'my; commands; go ; here'" ];`.

@zimbatm @bachp @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214323
