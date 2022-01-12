From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.interpreter on inline scripts using python for python packages
Date: Wed, 12 Jan 2022 12:18:47 +0000
Message-ID: <154754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154754
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While working on #153896 I received [this review](https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782340298) from @jonringer about the python interpreter used and then checked on other packages. There are some of them that got merged without this detail, even PRs authored by me.

I plan this as a tracking issue, I might send a PR fixing the occurences

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone nixpkgs
2. cd into `pkgs/development/python-modules`
3. with ripgrep, run `rg 'python '`
4. Look for likely occurences

### Expected behavior
Python calls using `${python.interpreter}` instead of plain `python`

### Screenshots
![image](https://user-images.githubusercontent.com/15693688/149138665-612513e6-9994-4d84-a147-a817145b3b53.png)

### Additional context
When I realized this the branch I am working on was based on `568e0bc498ee51fdd88e1e94089de05f2fdbd18b`

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/ydkfjk5v61jw0xvlzxcsfw7x59shzp4y-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154754
