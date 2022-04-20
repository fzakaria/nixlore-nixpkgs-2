From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Wed, 20 Apr 2022 17:55:20 +0000
Message-ID: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vscode-fhs fails to launch the terminal process (and other extension issues) if launched from within a `nix develop` session.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add vscode-fhs to your configuration.nix
2. Run `git clone https://github.com/breakds/flake-example-hello-repeater`
3. Run `nix develop`
4. Run `code .`
5. Go to the Terminal Menu and select New Terminal

### Expected behavior
A Terminal window should pop up. Instead the bash process dies.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/4325700/164291466-49254e81-42e4-499e-9fc9-95135acc6b91.png)

### Additional context
This also impacts cmake from the CMake Tools extension. The same problem manifests in the Nix Env Selector extension as missing symbols from `nix-shell`.

### Notify maintainers

@eadwu @Synthetica9 @maxeaubrey @bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 4 paths will be fetched (0.03 MiB download, 0.15 MiB unpacked):
  /nix/store/4ybkncn05qbhgbdxg9sxdgpm1jpdx76w-gcc-wrapper-10.3.0
  /nix/store/83l8wwrx7xs3mh9sbbj6whmyx8y4cz36-stdenv-linux
  /nix/store/c4k3fcsp5cqg9v0rpac9qbqmbkm6a7pk-binutils-wrapper-2.35.2
  /nix/store/wsjfqi1r5f6r9jvxm8kji8q0cdahfjpl-expand-response-params
copying path '/nix/store/wsjfqi1r5f6r9jvxm8kji8q0cdahfjpl-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/c4k3fcsp5cqg9v0rpac9qbqmbkm6a7pk-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4ybkncn05qbhgbdxg9sxdgpm1jpdx76w-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/83l8wwrx7xs3mh9sbbj6whmyx8y4cz36-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05.20220417.1ffba9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169464
