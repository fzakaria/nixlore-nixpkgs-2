From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains IDE plugin codestream does not load properly
Date: Thu, 21 Jan 2021 14:03:19 +0000
Message-ID: <110342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110342
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[codestream plugin](https://plugins.jetbrains.com/plugin/12206-codestream-github-gitlab-bitbucket-prs-and-code-review)  [(repo)](https://github.com/TeamCodeStream/codestream/tree/master/jb) does not load in eg Rider 2020.3

Plugins can be installed from disk, so I will look into packaging a fixed version.

**To Reproduce**
Steps to reproduce the behavior:
1. install `jetbrains.rider`
2. Add codestream plugin
3. restart IDE
4. Observe crash report in error log (bottom right icon)

**Additional context**
Core issue looks similar to #66083
Plugin brings precompiled binaries and fails running them:
```
com.teamdev.jxbrowser.internal.ChromiumExtractorException: Failed to extract Chromium binaries into /tmp/JxBrowser/7.7.1
...
Caused by: java.io.IOException: Cannot run program "/tmp/JxBrowser/7.7.1/7zr-linux64": error=2, No such file or directory
...
```
**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 21.03.20210117.9231920 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(bara): `"nixos-21.03pre263901.68398d2dd50, nixos-19.09-19.09.2522.75f4ba05c63, nixpkgs-21.03pre263901.68398d2dd50"`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e, nixos-unstable"`
 - nixpkgs: `/home/bara/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- jetbrains.rider
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110342
