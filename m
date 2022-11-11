From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tfsec info links 404, affects all versions
Date: Fri, 11 Nov 2022 14:52:24 +0000
Message-ID: <200710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200710
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running tfsec, it will produce output containing links like this:

```console
# stable
https://aquasecurity.github.io/tfsec/1.21.2/checks/azure/database/enable-audit/
# unstable
https://aquasecurity.github.io/tfsec/1.28.1/checks/azure/database/enable-audit/
```

These links all 404, they should contain version numbers prefixed with `v`:

```console
# Would be correct
https://aquasecurity.github.io/tfsec/v1.21.2/checks/azure/database/enable-audit/
https://aquasecurity.github.io/tfsec/v1.28.1/checks/azure/database/enable-audit/
```

This is likely caused by the internal version string of the tfsec binary being incorrect, most likely due to manual patching during the build process. See the section below for details.

Already found and tested a fix for this, see #200716.

### Steps To Reproduce

This shows the issue quite clearly:

```console
$ nix-shell -p tfsec --run "tfsec --version"
1.28.1
```

For comparison, the version served via docker:

```console
$ docker run --rm -it aquasec/tfsec --version
v1.28.1
```

### Expected behavior

The output of `tfsec --version` should be prefixed with a `v`.

### Notify maintainers
@fabaff 
@marsam 
@peterromfeldhk 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixpkgs-22.05pre370005.bd4dffcdb7c"`
 - channels(feuh): `"stable-22.05pre384030.42ad3b9bdf2, unstable-22.11pre425584.72d8853228c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200710
