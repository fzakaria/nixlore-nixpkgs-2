From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner has a single HOME for concurrent jobs
Date: Wed, 14 Sep 2022 01:38:10 +0000
Message-ID: <191136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191136
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every gitlab-runner job uses /var/lib/gitlab-runner as its HOME. This is not desirable since a job modifying HOME will not be reproducible.

For example, I wanted to be able to use `builtins.fetchgit` to clone another repository on my Gitlab instance, and was following this [Stack Overflow post](https://stackoverflow.com/questions/53391229/clone-another-gitlab-repository-in-gitlab-ci-script) by adding
```
git config --global url."https://gitlab-ci-token:${CI_JOB_TOKEN}@your-gitlab.com/".insteadOf "ssh://git@your-gitlab.com/"
```
to my job, but that causes these git configurations to build up and overlap each other in `/var/lib/gitlab-runner/.gitconfig`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run two jobs that `echo $HOME`

### Expected behavior
HOME is set to some temporary directory.

### Notify maintainers
@bachp @zimbatm @globin @yayayayaka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191136
