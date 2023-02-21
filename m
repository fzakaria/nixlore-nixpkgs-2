From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helmfile version set to 0.0.0-dev
Date: Tue, 21 Feb 2023 23:54:47 +0000
Message-ID: <217592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217592
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`helmfile` reports the wrong version

```
❯ nix-shell -p helmfile -I nixpkgs=/nix/var/nix/profiles/per-user/nelson/channels/nixos-unstable --run 'helmfile --version'
helmfile version 0.0.0-dev
```

This is a problem because it causes issues with `helmfile.lock` file

e.g. 
```
helmfile deps
```
```
$ git diff
+++ b/namespaces/kube-system/helmfile.lock
@@ -1,10 +1,10 @@
-version: 0.145.2
+version: 0.0.0-dev
...
```

### Steps To Reproduce
1. install `helmfile` from `unstable`
2. observe the version number is wrong 

### Expected behavior
1. the version should be set using the git version tag

### Additional context
The version path changed from
```github.com/helmfile/helmfile/pkg/app/version.Version```
to
```go.szostok.io/version.version```
in commit
https://github.com/helmfile/helmfile/pull/412/commits/8e45843aa651bcad833221d3984bb598e9fd0f34

### Notify maintainers
@yurrriq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217592
