From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.path is very slow (20x slower hello package)
Date: Fri, 22 Sep 2023 08:26:42 +0000
Message-ID: <256640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256640
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using pkgs.path in my flakes make evaluation of evaluation of the hello package 20x slower

### Steps To Reproduce

```
$ nix run github:Mic92/pkgs.path-sucks
hello without pkgs.path
"/nix/store/46i21v678kqbn556jyqkmg0g27ph9r3l-hello-2.12.1"

real    0m0.246s
user    0m0.137s
sys     0m0.079s
hello with pkgs.path
"/nix/store/bydmjwsngb2w8gxfwmw62620sblqy6r2-hello-2.12.1"

real    0m4.978s
user    0m0.428s
sys     0m0.543s
```

### Expected behavior

pkgs.path shouldn't have any overhead.


### Additional context

https://github.com/Mic92/pkgs.path-sucks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256640
