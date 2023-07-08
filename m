From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: volta node installed version not working
Date: Sat, 08 Jul 2023 20:29:20 +0000
Message-ID: <242338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242338
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to use nodejs/yarn/npm through volta (see https://github.com/NixOS/nixpkgs/pull/217233), with home manager. After setting the VOLTA_HOME variable, running `volta install node` and bit of fiddling trying to make it work I get an error `Volta error: Node is not available.`. Looking into the logs it seems the `libstdc++.so.6` library is not installed at runtime, but not sure if that's the issue

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `volta` package
2. `volta install node`
3. node --version

### Expected behavior
node --version volta installed node version

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/17787042/b6305c65-fcf3-4f98-a5f9-ce9df68e7021)
![image](https://github.com/NixOS/nixpkgs/assets/17787042/f161877f-a46d-477c-82c1-86b0020060d6)
![image](https://github.com/NixOS/nixpkgs/assets/17787042/cf970042-bc53-4571-8645-247fd1ee819b)

### Additional context
Add any other context about the problem here.

### Notify maintainers

package added by @cideM

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info
copying path '/nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1784.d8bb6c681cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(daniel): `"home-manager, nixpkgs"`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/home/daniel/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242338
