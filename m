From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switching users doesn't work since staging merge
Date: Sun, 03 Jan 2021 12:39:50 +0000
Message-ID: <108313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Running

`$ su - pbb`

results in the following error:

`su: Module is unknown`

**To Reproduce**
Steps to reproduce the behavior:
1. Build a nixos vm with two users from master, for example with this nixos-config:
```
{ ... }:

{
  users.users.root.initialPassword = "123";
  users.users.a = {
    isNormalUser = true;
    initialPassword = "123";
  };
  users.users.b = {
    isNormalUser = true;
    initialPassword = "123";
  };
}
```
2. log in as a
3. attempt to switch the user using "su - b"

**Expected behavior**
After entering the correct password, a shell in the requested user should be started.

**Screenshots**
![screenshot1](https://user-images.githubusercontent.com/3250809/103478507-87605480-4dc7-11eb-82e0-9e87e3e6965a.png)

**Additional context**
I commented in https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-753126619 before it was merged to raise awareness of this problem.

I hope this will not reach nixos-unstable and lock someone out of their system.

**Notify maintainers**

**Metadata**

`shadow` doesn't have a mantainer, but these people changed it previously:

@NeQuissimus @dtzWill @TredwellGit

Also pinging @FRidh because this was part of the staging PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108313
