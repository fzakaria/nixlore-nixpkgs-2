From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logrotate adds bloat to installation media closure
Date: Sat, 26 Feb 2022 17:26:20 +0000
Message-ID: <162001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162001
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A recently merged PR has made quite a negative impact on the size (and build time) of the `sdImage` and cd image closure by enabling logrotate by default.

- https://github.com/NixOS/nixpkgs/pull/159187

Added size (last column) on my `sdimage`

```
unit-logrotate.service                                   531.04 MiB (60.84 MiB)
logrotate-3.19.0                                        225.29 MiB (60.83 MiB)
mailutils-3.14                                          224.68 MiB (60.72 MiB)
guile-2.2.7                                              89.45 MiB (43.27 MiB)
```

It adds 60 MB and pulls in Guile via indirect dependencies. 60 MB to send an email (I suppose) seems a bit much. `mailutils` has 11 MB NAR size and adds another 43 MB via Guile.

I noticed this as I caught my cross builder building Guile for over an hour.

Most problematic path:
```
# nix why-depends --derivation /nix/store/wan8hvakmsjfcmrgvnb70sffs7ybyjby-nixos-system-nixos-22.05pre-git.drv /nix/store/sa9rzkxqgxsf4yl5j9w8r4cb7d6cldql-guile-2.2.7.drv
/nix/store/wan8hvakmsjfcmrgvnb70sffs7ybyjby-nixos-system-nixos-22.05pre-git.drv
└───/: …-env.drv",["out"]),("/nix/store/ncyilwdnr3rg4xxklrihcl4wp50hy24a-etc.drv",["out"]),("/nix/store/…
    → /nix/store/ncyilwdnr3rg4xxklrihcl4wp50hy24a-etc.drv
    └───/: …ated.drv",["out"]),("/nix/store/6pf8r7n5v0jy91ya3r0p9kg116fkkljg-system-units.drv",["out"]),("/n…
        → /nix/store/6pf8r7n5v0jy91ya3r0p9kg116fkkljg-system-units.drv
        └───/: …vice.drv",["out"]),("/nix/store/in1aldq37mi7lx9r7fbilqlf9dmpnjqk-unit-logrotate.service.drv",["o…
            → /nix/store/in1aldq37mi7lx9r7fbilqlf9dmpnjqk-unit-logrotate.service.drv
            └───/: …-9.0.drv",["out"]),("/nix/store/jc26bi08y444zblqw5503n9ln0i5g49y-logrotate-3.19.0.drv",["out"]),…
                → /nix/store/jc26bi08y444zblqw5503n9ln0i5g49y-logrotate-3.19.0.drv
                └───/: …e-3.19.0","","")],[("/nix/store/6m5cyj32xkgd0rblxy5hwh7h4dv3q1dq-mailutils-3.14.drv",["out"]),("…
                    → /nix/store/6m5cyj32xkgd0rblxy5hwh7h4dv3q1dq-mailutils-3.14.drv
                    └───/: …10.0.drv",["out"]),("/nix/store/sa9rzkxqgxsf4yl5j9w8r4cb7d6cldql-guile-2.2.7.drv",["dev"]),("/ni…
                        → /nix/store/sa9rzkxqgxsf4yl5j9w8r4cb7d6cldql-guile-2.2.7.drv
```

Some ideas:
- Disabling logrotate for installation media
- Investigate whether there's an alternative to `mailutils` for logrotate?
- Removing Guile support from mailutils (still would add ~17 MB)
 
Related:
- https://github.com/NixOS/nixpkgs/issues/159612

@martinetd @orivej @vrthra @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162001
