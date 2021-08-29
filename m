From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Password hashes from mkpasswd result in unusable passwords
Date: Sun, 29 Aug 2021 15:32:57 +0000
Message-ID: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [nixos manual suggests](https://nixos.org/manual/nixos/stable/#sec-user-management):

> Passwords may still be assigned by setting the user's hashedPassword option. A hashed password can be generated using `mkpasswd -m sha-512`.

Unfortunately, this outputs password hashes that do not let the user in when using the password being set. Another method of getting a salted password hash [from stackoverflow](https://unix.stackexchange.com/a/76337) results in a password hash that does work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `mkpasswd -m sha-512` and enter a randomly-generated password (I set a 27-character password consisting of lowercase letters and digits).
2. Set `users.users.root.hashedPassword = "<the emitted hash>";` in system config
3. `nixos-rebuild switch`
4. `su` and enter the randomly-generated password above
5. `su: Authentication failure`
6. Use `nix-shell -p python3 --run "python -c 'import crypt,getpass; print(crypt.crypt(getpass.getpass(), crypt.mksalt(crypt.METHOD_SHA512)))'"` to get a password hash; set that and rebuild
7. `su` and enter the randomly-generated password
8. root login shell opens.

### Expected behavior
`su` should accept the password in step 5.

### Additional context

I have many suspicions on why mkpasswd-emitted hashes don't work, but haven't yet evaluated any of them:
* input too long
* broken hash algorithm
* broken salt?

### Notify maintainers

@fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/npgpi8bip0qsh860rr3z6qrq5iwr04sd-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [mkpasswd]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136104
