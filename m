From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginxModules: some modules fail to build
Date: Thu, 18 Jun 2020 01:40:06 +0000
Message-ID: <90702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90702
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this up as half bug report, half discussion. I was a little surprised to discover that this module wasn't available in the cache - are there other potential 404s or incompatibilities lurking in the Nginx modules?

The `src` for `statsd` in nginx/modules.nix is broken: [github.com/apcera](https://github.com/apcera) no longer has any publicly-facing repositories.

This can be easily verified with this `nix-build` invocation:
```
$ nix-build -E '{ pkgs ? import <nixpkgs> {} }: pkgs.nginx.override { modules = [ pkgs.nginxModules.statsd ]; }'
these derivations will be built:
  /nix/store/9ww8i4mzy2ym9bpkfq1qdwwgfipjkldy-source.drv
  /nix/store/ix21g7pd433iwgxb3dkcbhwy7gvk8qsn-nginx-1.18.0.drv
these paths will be fetched (0.99 MiB download, 0.99 MiB unpacked):
  /nix/store/hxa3gqx34w019jgdjp756pdfwnlq5nry-nginx-1.18.0.tar.gz
copying path '/nix/store/hxa3gqx34w019jgdjp756pdfwnlq5nry-nginx-1.18.0.tar.gz' from 'https://cache.nixos.org'...
building '/nix/store/9ww8i4mzy2ym9bpkfq1qdwwgfipjkldy-source.drv'...

trying https://github.com/apcera/nginx-statsd/archive/b970e40467a624ba710c9a5106879a0554413d15.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/9ww8i4mzy2ym9bpkfq1qdwwgfipjkldy-source.drv' failed with exit code 1
cannot build derivation '/nix/store/ix21g7pd433iwgxb3dkcbhwy7gvk8qsn-nginx-1.18.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ix21g7pd433iwgxb3dkcbhwy7gvk8qsn-nginx-1.18.0.drv' failed
```
**Metadata:**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-7648-generic, Pop!_OS, 19.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(gustavderdrache): `"nixpkgs-20.09pre229671.9d0c3ffe678"`
 - nixpkgs: `/home/gustavderdrache/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90702
