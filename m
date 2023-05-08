From: "yanns" <yanns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VScodium: chmod: cannot access 'resources/app/node_modules/node-pty/build/Release/spawn-helper': No such file or directory
Date: Mon, 08 May 2023 12:48:27 +0000
Message-ID: <230675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230675
X-GitHub-Login: yanns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
error: builder for '/nix/store/hwnjakcz1rbayxsqs2zx5jll8a4ncky6-vscodium-1.77.3.23102.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/a9rw5anrxqj3vxn7d2jvl0m3n4n6qc0v-VSCodium-darwin-arm64-1.77.3.23102.zip
       > source root is VSCodium.app
       > setting SOURCE_DATE_EPOCH to timestamp 1681330400 of file VSCodium.app/Contents/_CodeSignature/CodeResources
       > patching sources
       > chmod: cannot access 'resources/app/node_modules/node-pty/build/Release/spawn-helper': No such file or directory
       > /nix/store/w71caj9pkfsin952sslh62rn7kxqx5h4-stdenv-darwin/setup: line 145: pop_var_context: head of shell_variables not a function context
```

### Steps To Reproduce
I'm using [fleek](https://getfleek.dev/), and I'm trying to perform an update:
```
fleek update --apply
```

### Expected behavior
The update works.

### Notify maintainers
@Synthetica9 
@turion 
@bobby285271 
(information found from https://search.nixos.org/packages?channel=22.11&show=vscodium&from=0&size=50&sort=relevance&type=packages&query=vscodium)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(yannsimon): `""`
 - nixpkgs: `/nix/store/lclspdd4zq3jv6ka6m35nq968rk7wmbf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230675
