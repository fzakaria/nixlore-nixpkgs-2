From: "Donaim" <Donaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p7zip wrapper reveals password
Date: Tue, 06 Apr 2021 10:37:36 +0000
Message-ID: <118654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118654
X-GitHub-Login: Donaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
7z supports encryption via `-p` CLI switch. 
The issue with it being a CLI argument is that password may be visible from ex. htop.
The solution that 7z uses is that it modifies its process info so that the password is replaced by "*".

However, nixos runs 7z executable via wrapper script:
```
#!/nix/store/$hash-bash-4.4-p23/bin/sh
"/nix/store/$hash-p7zip-17.01/lib/p7zip/7z" "$@"
```
Now "bash" does not hide its CLI arguments, so the password is visible again.

**To Reproduce**
Steps to reproduce the behavior:
1. truncate -s 10G temporary # create experimental file
2. 7z a -p1234 x.7z temporary
3. ps -af | grep "7z.*temporary"
4. echo wow # observe the password in plaintext

**Expected behavior**
Password is hidden.

**Additional context**
7z version:
```
readlink -f $(which 7z)
/nix/store/kb39lv96mdcpzxqn3k6yrc4rnc6rv81i-p7zip-17.01/bin/7z
```

**Notify maintainers**
@7c6f434c

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.3670.310885ec804 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(admin): `"nixos-unstable-21.05pre279456.04a2b269d89, nixpkgs-20.09.3732.91b77fe6942"`
 - nixpkgs: `/home/admin/.nix-defexpr/channels/nixpkgs`
```

**Possible solution**
Add `exec` to the wrapper script, so the bash process will be replaced by 7z process

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118654
