From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fossil: 2.16 -> 2.17
Date: Sun, 17 Oct 2021 16:11:02 +0000
Message-ID: <142010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142010
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While here, also add option to prefer internal/bundled sqlite3 which is what `fossil` seems to prefer.

ATM, fossil 2.17 fails to build with sqlite 3.36.0:
```
       > gcc -Wall -Wdeclaration-after-statement -DFOSSIL_ENABLE_JSON -DFOSSIL_DYNAMIC_BUILD=1  -g -O2 -DHAVE_AUTOCONFIG_H -D_HAVE_SQLITE_CONFIG_H -o fossil   bld/linenoise.o bld/shell.o bld/th.o bld/th_lang.o bld/th_tcl.o bld/cson_amalgamation.o bld/add.o bld/ajax.o bld/alerts.o bld/allrepo.o bld/attach.o bld/backlink.o bld/backoffice.o bld/bag.o bld/bisect.o bld/blob.o bld/branch.o bld/browse.o bld/builtin.o bld/bundle.o bld/cache.o bld/capabilities.o bld/captcha.o bld/cgi.o bld/chat.o bld/checkin.o bld/checkout.o bld/clearsign.o bld/clone.o bld/color.o bld/comformat.o bld/configure.o bld/content.o bld/cookies.o bld/db.o bld/delta.o bld/deltacmd.o bld/deltafunc.o bld/descendants.o bld/diff.o bld/diffcmd.o bld/dispatch.o bld/doc.o bld/encode.o bld/etag.o bld/event.o bld/export.o bld/extcgi.o bld/file.o bld/fileedit.o bld/finfo.o bld/foci.o bld/forum.o bld/fshell.o bld/fusefs.o bld/fuzz.o bld/glob.o bld/graph.o bld/gzip.o bld/hname.o bld/hook.o bld/http.o bld/http_socket.o bld/http_ssl.o bld/http_transport.o bld/import.o bld/info.o bld/interwiki.o bld/json.o bld/json_artifact.o bld/json_branch.o bld/json_config.o bld/json_diff.o bld/json_dir.o bld/json_finfo.o bld/json_login.o bld/json_q
uery.o bld/json_report.o bld/json_status.o bld/json_tag.o bld/json_timeline.o bld/json_user.o bld/json_wiki.o bld/leaf.o bld/loadctrl.
o bld/login.o bld/lookslike.o bld/main.o bld/manifest.o bld/markdown.o bld/markdown_html.o bld/md5.o bld/merge.o bld/merge3.o bld/moderate.o bld/name.o bld/patch.o bld/path.o bld/piechart.o bld/pikchr.o bld/pikchrshow.o bld/pivot.o bld/popen.o bld/pqueue.o bld/printf.o bld/publish.o bld/purge.o bld/rebuild.o bld/regexp.o bld/repolist.o bld/report.o bld/rss.o bld/schema.o bld/search.o bld/security_audit.o bld/setup.o bld/setupuser.o bld/sha1.o bld/sha1hard.o bld/sha3.o bld/shun.o bld/sitemap.o bld/skins.o bld/smtp.o bld/sqlcmd.o bld/stash.o bld/stat.o bld/statrep.o bld/style.o bld/sync.o bld/tag.o bld/tar.o bld/terminal.o bld/th_main.o bld/timeline.o bld/tkt.o bld/tktsetup.o bld/undo.o bld/unicode.o bld/unversioned.o bld/update.o bld/url.o bld/user.o bld/utf8.o bld/util.o bld/verify.o bld/vfile.o bld/wiki.o bld/wikiformat.o bld/winfile.o bld/winhttp.o bld/xfer.o bld/xfersetup.o bld/zip.o -lm -lresolv -lsqlite3 -lssl -lcrypto -lz -ldl
       > /nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ld: bld/shell.o: in function `runOneSqlLine':
       > /build/fossil-2.17/src/shell.c:21841: undefined reference to `sqlite3_total_changes64'
       > /nix/store/a4mmjm3bblxwp8h53bcfx3dly80ib0ba-binutils-2.35.1/bin/ld: /build/fossil-2.17/src/shell.c:21841: undefined reference to `sqlite3_changes64'
       > collect2: error: ld returned 1 exit status
       > make: *** [src/main.mk:749: fossil] Error 1
```
###### Motivation for this change

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142010
base-commit: cd62fdab5cc3c96f0901e05b4d197e626fca17b5
