From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Tue, 08 Jun 2021 01:51:01 +0000
Message-ID: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
during nixos-install a error appears ```getting attributes of path /nix/store/...: No such file or directory```
the person who told me about this is @epsyle
i was using his dotfiles to test https://github.com/epsyle/snowflake/tree/c13f37ac19942bdcc3ddced28015b47b10e1f6b2

i did this in a vm and he did it on hw

**To Reproduce**
Steps to reproduce the behavior:
1. boot `nixos-minimal-21.05.804.5de44c15758-x86_64-linux.iso`
2. create a root partition
3. add fira-code in to your systemPackages
4. nixos-install

**Expected behavior**
install should work

**Screenshots**
![Screenshot_nixos-unstable_2021-06-08_02:34:54](https://user-images.githubusercontent.com/56650223/121108127-dba5af80-c811-11eb-8d62-2a41e516ec42.png)

**Additional context**
after `nix-build '<nixpkgs>' -A fira-code` or `nix-shell -p fira-code` the install will continue until there's a another error of the same type which can be fixed by doing the same thing
![Screenshot_nixos-unstable_2021-06-08_04:29:14](https://user-images.githubusercontent.com/56650223/121108255-1ad40080-c812-11eb-882f-ad9b46eb3514.png)
`nix-store --repair-path /nix/store/41qphrp1ksc1fqm01i7khs30n1zjl56r-fira-code-5.2` would fix it too

I hope this issue will help new people who are searching for a fix

Maybe related https://github.com/NixOS/nix/issues/1281

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.804.5de44c15758"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126141
