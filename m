From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissfft: 131 -> 131.1.0
Date: Sun, 18 Apr 2021 11:56:51 +0000
Message-ID: <119758.c821980083@nixpkgs.nixlore.dev>
In-Reply-To: <119758@nixpkgs.nixlore.dev>
References: <119758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119758#issuecomment-821980083
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119758` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ardour_5
- kissfft
- qm-dsp

---

Result of `nixpkgs-review pr 119758` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- ardour_5
- kissfft
- qm-dsp

---

Result of `nixpkgs-review pr 119758` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 packages built:

- kissfft

---

Tested on all 3 platforms:
```sh
$ nix-build -E '
with import ./. { };

kissfft.override {
  datatype = "float";
  withTools = true;
  enableOpenmp = true;
}
'
$ ./result/bin/fastconv-float-openmp
# Doesn't crash
$ cat ./result/lib/pkgconfig/kissfft.pc
# Looks fine
```
