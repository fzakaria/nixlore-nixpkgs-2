From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.kubo: ipfs CLI only works under root
Date: Sun, 26 Mar 2023 19:23:12 +0000
Message-ID: <223289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223289
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running an ipfs/kubo node using `services.kubo.enable = true`, the `ipfs` CLI is not usable unless executed with root privileges. E.g.:

```console
❯ ipfs id
Error: error loading plugins: open /var/lib/ipfs/config: permission denied
❯ sudo -E ipfs id
{
	"ID": ...
}
```

I don't know if that's a bug or the intended behaviour.
There's a NixOS test for kubo, which tests `ipfs ... id`, but only runs it with root privileges:
https://github.com/NixOS/nixpkgs/blob/151981821c03435ee8047f6c1b9367c1a26788ed/nixos/tests/kubo.nix#L30

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.kubo.enable = true`
2. `ipfs id` `->` get a "permission denied" error
3. `sudo -E ipfs id`

### Expected behavior

Both commands print the json with node public info.
If step 2 was supposed to fail after all, I expected to see a different description of the module or a comment in the test.

### Notify maintainers

- @Luflosi (`services.kubo` maintainer)
-  @Ericson2314 (edited the nixos test)

As I said, I don't know if this was the intended behaviour. Just in case, I apologize for the noise 🙃 
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230314.7067edc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223289
