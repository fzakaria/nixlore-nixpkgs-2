From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Sat, 16 Apr 2022 00:03:33 +0000
Message-ID: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Merely installing `libxfs` aka. `xfsprogs.dev` as opposed to the full `xfsprogs`
package does not make mkfs.xfs(1) reachable via `PATH` lookup.

Consider creating a new XFS filesytem from scratch without having any XFS
tooling installed:

```console
$ mkfs.xfs -h
The program 'mkfs.xfs' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p libxfs
$ nix-shell -p libxfs
[... download...]
[... do the work...]
$ exit
# nixos-rebuild edit
[... add libxfs to environment.systemPackages...]
# nixos-rebuild switch
$ mkfs.xfs
The program 'mkfs.xfs' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p libxfs
```

nix-shell(1) does the trick and installing libxfs does install it, but
mkfs.xfs(1) remains unreachable unless explicitly spawn a shell each time.

Installing "xfsprogs" rather than "libxfs" system wide sucessfully makes
mkfs.xfs(1) available without nix-shell(1), but it also pulls in undesired
all the other XFS tools.

### Steps To Reproduce
1. `# nixos-rebuild edit`
2. [... add "libxfs" to `environment.systemPackages`...]
3. `# nixos-rebuild switch`
4. `$ mkfs.xfs -h`

### Expected behavior
Installing "libxfs" system wide should make mkfs.xfs(1) available.

### Notify maintainers
@dezgeg @ajs124

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre368234.fd364d26885`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(kn): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168843
