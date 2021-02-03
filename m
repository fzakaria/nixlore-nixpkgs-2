From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Wed, 03 Feb 2021 12:48:03 +0000
Message-ID: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A file that is explicitly created to contain secrets, namely the `REGISTRATION_TOKEN` for new gitlab runners ends up in the nix store

**To Reproduce**
Steps to reproduce the behavior:
1. register a gitlab runner with the module

**Expected behavior**
Secrets don't end up in the nix store

**Screenshots**
```
#!/nix/store/a3fc4zqaiak11jks9zd579mz5v0li8bg-bash-4.4-p23/bin/bash
export CONFIG_FILE=$HOME/.gitlab-runner/config.toml

mkdir -p $(dirname $HOME/.gitlab-runner/config.toml)

# remove no longer existing services
gitlab-runner verify --delete

# current and desired state
NEEDED_SERVICES=$(echo [redacted]_2eb9db2bdcdd | tr " " "\n")
REGISTERED_SERVICES=$(gitlab-runner list 2>&1 | grep 'Executor' | awk '{ print $1 }')

# difference between current and desired state
NEW_SERVICES=$(grep -vxF -f <(echo "$REGISTERED_SERVICES") <(echo "$NEEDED_SERVICES") || true)
OLD_SERVICES=$(grep -vxF -f <(echo "$NEEDED_SERVICES") <(echo "$REGISTERED_SERVICES") || true)

# register new services
if echo "$NEW_SERVICES" | grep -xq [redacted]; then
  bash -c 'set -a && source /nix/store/g66mg8nnahgf0q76x8qi97zs3awqyciw-[redacted].registration && \
 gitlab-runner register \
 --non-interactive \
 --name [redacted]_2eb9db2bdcdd \
[...]
```
Contents of  `/nix/store/g66mg8nnahgf0q76x8qi97zs3awqyciw-[redacted].registration`:
```
CI_SERVER_URL=https://gitlab.[redacted].de/
REGISTRATION_TOKEN=[redacted]
SSH_USER=mainsite
SSH_HOST=localhost
SSH_PORT=22
SSH_IDENTITY_FILE=/var/lib/gitlab-runner/.ssh/id_ed25519
```
**Notify maintainers**
@misuzu
@bachp @zimbatm @globin

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 20.09.2936.90cec09c364 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2936.90cec09c364"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gitlab-runner
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111746
