From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to perform a docker login on an AWS ECR repository
Date: Thu, 23 Dec 2021 22:33:36 +0000
Message-ID: <151920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151920
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to login in an AWS ECR repository, it fails.

### Steps To Reproduce

1. Create `~/.docker/config.json` with `{"credsStore": "ecr-login"}`
2. Load your AWS's account credentials in your environment variable
3. Run the login command

Here's the result:
```
$ aws ecr get-login-password --region <<region>> | docker login --username AWS --password-stdin <<account-id>>.dkr.ecr.<<region>>.amazonaws.com
Error saving credentials: error storing credentials - err: exit status 1, out: `not implemented`
```
### Expected behavior
login should works

### Additional context
It works with my ArchLinux.

### Notify maintainers
@kalbasit

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre338578.a2e281f5770"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151920
