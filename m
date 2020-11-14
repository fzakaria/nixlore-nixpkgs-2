From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: preStart fails when there are users with a space in their username
Date: Sat, 14 Nov 2020 19:45:06 +0000
Message-ID: <103831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103831
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When there are users with a space in their name, who have at least one repository with hooks, the [hook pre-processing code](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/misc/gitea.nix#L491) in the `preStart` script will break, because the resulting paths are interpreted as space-delimited sets of arguments by `sed`, leading to the following kind of failure:
```
Nov 14 20:27:19 nixos gitea-pre-start[16073]: sed: can't read /var/lib/repositories/susan: No such file or directory
Nov 14 20:27:19 nixos gitea-pre-start[16073]: sed: can't read matthew/technicalsupport.git/hooks/update.d/gitea: No such file or directory
```
(The original repository path here was `/var/lib/repositories/susan matthew/technicalsupport.git`.)

**To Reproduce**
Steps to reproduce the behavior:
1. Create a user with a space in their username
2. Create a repository
3. Somehow have it contain hooks (not sure if this is the case by default, or requires pushing a commit)
4. Restart Gitea service

**Expected behavior**
Not breaking :)

**Additional context**

I don't know whether Gitea allows usernames with a space in them, but Gogs did, so this can be an issue when migrating to Gitea.

**Notify maintainers**

@srhb

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 20.09.1758.3090c650411 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gitea
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103831
