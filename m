From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: showoff
Date: Thu, 15 Jun 2023 08:53:04 +0000
Message-ID: <237882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237882
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build 'nixpkgs#showoff`

### Build log

```
$ nix build 'nixpkgs#showoff'
error: builder for '/nix/store/bckp4mzpsdwrirxclq5c8gx41dij7fis-ruby3.1.4-nokogiri-1.10.1.drv' failed with exit code 1;
       last 10 log lines:
       >       |         ^~~~~~~~~~~~~
       > xml_document.c:511:3: note: in expansion of macro 'rb_scan_args'
       >   511 |   rb_scan_args(argc, argv, "03", &mode, &incl_ns, &with_comments);
       >       |   ^~~~~~~~~~~~
       > make: *** [Makefile:247: xml_document.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/5lk9rny3bfyvqwbwadbgw687xgns3z2z-ruby3.1.4-nokogiri-1.10.1/lib/ruby/gems/3.1.0/gems/nokogiri-1.10.1 for inspection.
       > Results logged to /nix/store/5lk9rny3bfyvqwbwadbgw687xgns3z2z-ruby3.1.4-nokogiri-1.10.1/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/nokogiri-1.10.1/gem_make.out
       For full logs, run 'nix log /nix/store/bckp4mzpsdwrirxclq5c8gx41dij7fis-ruby3.1.4-nokogiri-1.10.1.drv'.
error: 1 dependencies of derivation '/nix/store/wng86844hczzfgxnbi91abnlppyvx8a5-showoff-0.20.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w3d3gdvajxirjq4bp0mmqd1f3cmak9qf-showoff-0.20.1.drv' failed to build
```

### Additional context

Possibly related to https://github.com/nix-community/bundix/pull/68

### Notify maintainers
@mwilsoncoding @nicknovitski 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.179, NixOS, 23.05 (Stoat), 23.05.885.bb8b5735d6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237882
