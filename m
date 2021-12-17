From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gitlab-runner`s are broken using podman's docker socket
Date: Fri, 17 Dec 2021 17:35:52 +0000
Message-ID: <151108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151108
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Due to docker and podman using different group names for handling authentication to the unix socket at `/var/run/docker.sock`, the `gitlab-runner` service does not have permission to communicate with the socket when running podman instead of docker.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable podman as the oci-containers backend and enable the docker compat socket:
```nix
 virtualisation.docker.enable = false;
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
  };
  virtualisation.oci-containers.backend = "podman";
```
2. Create a gitlab-runner using docker:
```nix
 services.gitlab-runner = {
    enable = true;
    services = {
      general-purpose = with lib; {
        tagList = [ "general-purpose" "docker" "linux" config.networking.hostName ];
        requestConcurrency = 1;
        runUntagged = true;
        limit = 1;
        registrationConfigFile = config.sops.secrets."gitlab-runner/general-purpose/registrationConfigFile".path;
        dockerImage = "alpine";
      };
    };
  };
```
3. Try to run a pipeline and observe the following error in gitlab's job logs:
```console
Running with gitlab-runner 13.12.0 (v13.12.0)
  on general-privileged_flea1_08c15e17f69e DQAHNQ83
resolve_secrets
Resolving secrets
resolve_secrets
prepare_executor
Preparing the "docker" executor
ERROR: Failed to remove network for build
ERROR: Preparation failed: Got permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Get "http://%2Fvar%2Frun%2Fdocker.sock/v1.25/info": dial unix /var/run/docker.sock: connect: permission denied (docker.go:858:0s)
Will be retried in 3s ...
ERROR: Failed to remove network for build
ERROR: Preparation failed: Got permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Get "http://%2Fvar%2Frun%2Fdocker.sock/v1.25/info": dial unix /var/run/docker.sock: connect: permission denied (docker.go:858:0s)
Will be retried in 3s ...
ERROR: Failed to remove network for build
ERROR: Preparation failed: Got permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Get "http://%2Fvar%2Frun%2Fdocker.sock/v1.25/info": dial unix /var/run/docker.sock: connect: permission denied (docker.go:858:0s)
Will be retried in 3s ...
ection_end:1638702181:prepare_executor
ERROR: Job failed (system failure): Got permission denied while trying to connect to the Docker daemon socket at unix:///var/run/docker.sock: Get "http://%2Fvar%2Frun%2Fdocker.sock/v1.25/info": dial unix /var/run/docker.sock: connect: permission denied (docker.go:858:0s)

```
### Expected behavior

The job is able to run.

### Screenshots

### Additional context

The service configuration adds the systemd service to the `docker` group via `systemd.services.<name>.serviceConfig.SupplementaryGroups` (https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/continuous-integration/gitlab-runner.nix#L561), if any of the runners is configured to use docker.

After checking on my system, if I have a `docker` group at all, I realized that only a `podman` group exists. Appending `podman` to `systemd.services.gitlab-runner.serviceConfig.SupplementaryGroups` then fixes the problem.

### Notify maintainers

@bachp @zimbatm @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.gitlab-runner
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151108
