From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09 getting warnings from mandb
Date: Mon, 12 Oct 2020 03:46:48 +0000
Message-ID: <100288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100288
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I didn't have this issue prior to 20.09.
When I rebuild my system I get warnings for packages like: `vim_configurable` and `waybar`.
```
$ sudo nixos-rebuild switch

...

Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/man5'. Wait.../nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/iqslcq3k6mb46blgbh9di93iycdf8am0-waybar-0.9.1/share/man/man5/waybar-states.5.gz: whatis parse for waybar-states(5) failed
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/man7'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/cs...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/cs/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de.ISO8859-1...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de.ISO8859-1/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9/man1'. Wait.../nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/evim.1.gz: whatis parse for eview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9/man1/evim.1.gz: whatis parse for evim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for gvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for view(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for vim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for ex(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for rvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for rview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for rgvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for rgview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vim.1.gz: whatis parse for gview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9/man1/vimdiff.1.gz: whatis parse for vimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.ISO8859-9/man1/vimdiff.1.gz: whatis parse for gvimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.ISO8859-9/man1/vimtutor.1.gz: whatis parse for vimtutor(1) failed
done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/zh_TW...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/zh_TW/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ja...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ja/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl.ISO8859-2...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl.ISO8859-2/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr.ISO8859-1...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr.ISO8859-1/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr/man1'. Wait.../nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/evim.1.gz: whatis parse for eview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/evim.1.gz: whatis parse for evim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vimdiff.1.gz: whatis parse for vimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vimdiff.1.gz: whatis parse for gvimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for view(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for rview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for rgvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for rvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for rgview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for vim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for ex(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for gvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vim.1.gz: whatis parse for gview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr/man1/vimtutor.1.gz: whatis parse for vimtutor(1) failed
done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru.KOI8-R...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru.KOI8-R/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ko...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ko/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/ru/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fr/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/sv...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/sv/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/de/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pl.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/zh_CN...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/zh_CN/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da.UTF-8/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fi...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/fi/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da.ISO8859-1...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/da.ISO8859-1/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pt_BR...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/pt_BR/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it.ISO8859-1...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/it.ISO8859-1/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/hu...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/hu/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/id...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/id/man1'. Wait...done.
Processing manual pages under /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8...
Updating index cache for path `/nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8/man1'. Wait.../nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/evim.1.gz: whatis parse for eview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8/man1/evim.1.gz: whatis parse for evim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for gvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for view(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for vim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for ex(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for rvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for rview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for rgvim(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for rgview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vim.1.gz: whatis parse for gview(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8/man1/vimdiff.1.gz: whatis parse for vimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/sxxwci5p8gxvbr5bnzb9k8xkhcdwaz46-vim_configurable-8.2.1522/share/man/tr.UTF-8/man1/vimdiff.1.gz: whatis parse for gvimdiff(1) failed
/nix/store/hjqk6b67z51j8fn998hk6gkgqfx5drj2-man-db-2.9.3/bin/mandb: warning: /nix/store/5ccdml9s7ss9k0kg4l1y0mfzddifdlx8-man-paths/share/man/tr.UTF-8/man1/vimtutor.1.gz: whatis parse for vimtutor(1) failed
done.
```
It doesn't matter if I have `documentation.man.generateCaches` set.
I'm not sure if the title is descriptive enough

**To Reproduce**
Steps to reproduce the behavior:
1. Rebuild the system that involves updating manpages (I'm not 100% sure tho.)

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 20.09beta1057.0b8799ecaaf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(kazimazi): `""`
 - channels(root): `"nixos-20.09beta1057.0b8799ecaaf, nixos-stable-20.03.3107.067d8e6c9f4, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100288
