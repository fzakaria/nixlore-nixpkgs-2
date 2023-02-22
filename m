From: "DMaxter" <DMaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner 404
Date: Wed, 22 Feb 2023 17:41:20 +0000
Message-ID: <217721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217721
X-GitHub-Login: DMaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to add the `github-runner` service in my machine, but when I do `nixos-rebuild switch` it gives me a 404 executing the preaction.
At first, it gave me a timeout, so I have defined my own timeout and now it gives a 404, since it is using an endpoint that doesn't exist

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the `unstable` channel
2. Add
```nix
  services = {
    # GitHub Runner
    github-runner = {
      enable = true;
      name = "RUNNER NAME";
      url = "URL TO REPO";
      tokenFile = "THE FILE WITH THE TOKEN";
      serviceOverrides.TimeoutSec = 900;
    };
```
3. `nixos-rebuild switch`

### Expected behavior
Runner get registered

### Screenshots
![image](https://user-images.githubusercontent.com/35278584/220710098-a8631d4d-1405-4cc5-93f9-612c064ac9e6.png)


### Additional context
Add any other context about the problem here.

### Notify maintainers

@veehaitch 
@newAM 
@kfollesdal 
@aanderse
@zimbatm

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05pre456591.5a5adc2ad70`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"home-manager-22.05.tar.gz, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217721
