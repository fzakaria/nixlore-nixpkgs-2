From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unexpected interaction between python.withPackages and Python applications in nix-shell/nix develop
Date: Wed, 26 Apr 2023 17:48:41 +0000
Message-ID: <228362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228362
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The application Python leaks out onto $PATH:
```
$ nix-shell -p 'python310.withPackages (ps: with ps; [ pandas ])' which --pure
[nix-shell]$ which python3
/nix/store/xinwvh0r443zqys86hqs7sp5sbg5fzl5-python3-3.10.10-env/bin/python3
^D
$ nix-shell -p 'python310.withPackages (ps: with ps; [ pandas ])' snakemake which --pure
[nix-shell]$ which python3
/nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/bin/python3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228362
