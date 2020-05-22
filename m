From: "Derpford" <Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublime-merge cannot push to remote
Date: Fri, 22 May 2020 10:51:07 +0000
Message-ID: <88600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88600
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using Sublime-Merge, pushing to remote results in an error message: `.git doesn't look like a git repository.`

**To Reproduce**
Steps to reproduce the behavior:
1. Install both sublime-merge and git.
2. Open a repository.
3. Commit something, so that the local master is ahead of the remote.
4. Attempt a push.

**Expected behavior**
A password prompt appears, and the push continues as normal.

**Additional context**
Some earlier discussion occurred in [this issue](https://github.com/sublimehq/sublime_merge/issues/742) on the Sublime team's own github. We eventually found that the default.nix for sublime-merge seems to build, patch, and then discard a copy of `ssh-askpass`. This may be the source of the issue.

**Notify maintainers**

@zookatron

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
Output:
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev
copying path '/nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1866.a7c70f2e10b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sublime-merge
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88600
