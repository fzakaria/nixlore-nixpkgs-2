From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-help fails to detect browsers/opens in LibreOffice instead
Date: Sat, 16 Apr 2022 01:00:47 +0000
Message-ID: <168847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168847
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-help` always shows documentation in LibreOffice for me despite having
installed three different browsers.

### Steps To Reproduce
1. install browsers either through `environment.systemPackage` or nix-shell:
   `$ nix-shell -p firefox -p chromium -p w3m`
2. `$ nixos-help`
```console
kf.service.services: KApplicationTrader: mimeType "x-scheme-handler/file" not found
kf.service.services: KApplicationTrader: mimeType "x-scheme-handler/file" not found

```
[... LibreOffice opens...]

### Expected behavior
Opening the HTML pages in any of the three installed browsers.

### Additional context
Looking at the sources, I wonder how it is supposed to work in the first place:
```console
$ cat $(which nixos-help)
#!/nix/store/ld19k12mf0pa42ff43qs3sizamp09f03-bash-5.1-p16/bin/bash
# Finds first executable browser in a colon-separated list.
# (see how xdg-open defines BROWSER)
browser="$(
  IFS=: ; for b in $BROWSER; do
    [ -n "$(type -P "$b" || true)" ] && echo "$b" && break
  done
)"
if [ -z "$browser" ]; then
  browser="$(type -P xdg-open || true)"
  if [ -z "$browser" ]; then
    browser="/nix/store/844ypdf9zlwnzrhh2f9h3x60p5lpysnd-w3m-0.5.3+git20190105/bin/w3m"
  fi
fi
exec "$browser" /nix/store/g1gr02i6j8z4n3acjpcqfdbaxjs38i7n-nixos-manual-html/share/doc/nixos/index.html
```
`$BROWSER` is used but not defined anywhere in nixpkgs, so xdg-open(1) looks at
the file which is
```console
html=/nix/store/g1gr02i6j8z4n3acjpcqfdbaxjs38i7n-nixos-manual-html/share/doc/nixos/index.html
$ file -b $html
XML 1.0 document, Unicode text, UTF-8 text, with very long lines (9227)
$ head -n2 $html
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"><html xmlns="http://www.w3.org/1999/xhtml"><head><meta http-equiv="Content-Type" content="text/html; charset=UTF-8" /><title>NixOS Manual</title><link rel="stylesheet" type="text/css" href="style.css" /><link rel="stylesheet" type="text/css" href="overrides.css" /><link rel="stylesheet" type="text/css" href="highlightjs/mono-blue.css" /><script src="./highlightjs/highlight.pack.js" type="text/javascript"></script><script src="./highlightjs/loader.js" type="text/javascript"></script><meta name="generator" content="DocBook XSL Stylesheets V1.79.2" /><link rel="home" href="index.html" title="NixOS Manual" /><link rel="next" href="options.html" title="Appendix A. Configuration Options" /></head><body><div class="navheader"><table width="100%" summary="Navigation header"><tr><th colspan="3" align="center">NixOS Manual</th></tr><tr><td width="20%" align="left"> </td><th width="60%" align="center"> </th><td width="20%" align="right"> <a accesskey="n" href="options.html">Next</a></td></tr></table><hr /></div><div class="book"><div class="titlepage"><div><div><h1 class="title"><a id="book-nixos-manual"></a>NixOS Manual</h1></div><div><h2 class="subtitle">Version 22.05
```
No surprise xdg-open(1) picks a non-browser tool for it.

`BROWSER=firefox nixos-help` works around this does not help the "NixOS Manual"
.desktop entry.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre368234.fd364d26885`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(kn): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168847
