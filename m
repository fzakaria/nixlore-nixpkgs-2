From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix doesn't use .npmrc settings
Date: Thu, 23 Sep 2021 20:45:42 +0000
Message-ID: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `mkYarnPackage` function doesn't apply settings from `.npmrc`. I use font awesome pro, which requires setting an authentication token in `.npmrc`. When I try to build a package depending on it, I get a 401 because the auth token isn't included in the request.

Edit: Looks like the real issue is actually getting Nix to include the auth token header when downloading packages to the nix store.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `.npmrc` to your repo with similar contents:
```
@fortawesome:registry=https://npm.fontawesome.com/
//npm.fontawesome.com/:_authToken=TOKEN
```
2. Add font awesome pro as dependency. ([instructions](https://fontawesome.com/v5.15/how-to-use/on-the-web/setup/using-package-managers#installing-pro))
3. Try to build the package with `mkYarnPackage`

I know reproducing this exact situation may be unreasonable since it's a paid package, so there's probably a similar test you could run.

### Expected behavior
All settings in `.npmrc` applied when building a yarn package.

### Additional context
In the code, looks like yarn2nix may just need to copy over `.npmrc` during the buildPhase.

### Notify maintainers
@Stunkymonkey @happysalada 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(taylor@outschool.com): `"darwin, nixpkgs-21.11pre312229.08ef0f28e3a"`
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/taylor@outschool.com/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ mkYarnPackage ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139227
