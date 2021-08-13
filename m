From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Fri, 13 Aug 2021 16:11:44 +0000
Message-ID: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Not able to install any jdk* version when using docker nixos

### Steps To Reproduce
Steps to reproduce the behavior:

Create a docker file:
```dockerfile
FROM nixos/nix

RUN nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs
RUN nix-channel --update

RUN nix-env --install nixpkgs.jdk8 || nix-env --install nixos.jdk8 || nix-env --install jdk8 || \
  nix-env --install nixpkgs.jdk11 || nix-env --install nixos.jdk11 || nix-env --install jdk11 || \
  nix-env --install nixpkgs.jdk16 || nix-env --install nixos.jdk16 || nix-env --install jdk16
```
I also tried using openjdk instead of jdk, but that did also not work.

bash:
```bash
docker build -t .
```
### Expected behavior
A clear and concise description of what you expected to happen.

jdk should install, I tried using other packages in the same way and they
install flawlessly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

I now you can now do program.java=enable, but that only works in NixOS right?
The use of prefix like nixpkgs, nixos has always been confusing to me, so maybe I
did something wrong in this regard?

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixpkgs-21.11pre309233.70dc433f2eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, Alpine Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixpkgs-21.11pre309233.70dc433f2eb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133786
