From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner service including "/cache" mount for docker executors even if overridden
Date: Tue, 15 Dec 2020 11:34:50 +0000
Message-ID: <106960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106960
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When declaring a new gitlab runner service using the declarative config which is possible since NixOS 20.09, if I declare a runner using docker executor and explicitly set services.gitlab-runner.<runner_name>.dockerVolumes = [ "/cache:/cache:rw" ];  the actual generated config ends up with volumes = ["/cache:/cache:rw", "/cache"] which is not what I want and it does cause problems, as jobs fail with "ERROR: Preparation failed: volume for container path "/cache" is already defined".
services.gitlab-runner.services.<runner_name>.dockerDisableCache does not solve the issue, as I don't want to disable the cache, I just want to explicitly override the cache mount.

**To Reproduce**
Steps to reproduce the behavior:
1. set up a gitlab-runner service with docker executor (I have used "busybox" image) and services.gitlab-runner.<runner_name>.dockerVolumes = [ "/cache:/cache:rw" ];
2. let the runner register and run
3. /var/lib/gitlab-runner/.gitlab-runner/config.toml sets volumes to ["/cache:/cache:rw", "/cache"]

**Expected behavior**
 /var/lib/gitlab-runner/.gitlab-runner/config.toml should set volumes to ["/cache:/cache:rw"]

**Screenshots**
N/A

**Additional context**
If I understand it correctly, nix generates the actual config by first registering the runner with the registration token set in services.gitlab-runner.services.<runner_name>.registrationConfigFile, then grabbing the /etc/gitlab-runner/config.toml file and adding and overriding any options set declaratively in nix config. However, if cache is not disabled and at the same time the cache mount is explicitly overridden, it still adds the "/cache" mount the gitlab-runner generated in the config during registration. It should only add it in case the cache mount is not explicitly set declaratively.

**Notify maintainers**
@bachp @zimbatm @globin

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre235279.5717d9d2f7c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106960
