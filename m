From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Mon, 24 Jan 2022 00:17:39 +0000
Message-ID: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When specifying secrets via arguments, they will be exposed via `/proc/<pid>/cmdline` - this is also possible if passed indirectly via an environment variable, since the shell resolves the value. This can be trivially demonstrated like so:
```console
tlater ~ $ export SAMPLE_SECRET=20
tlater ~ $ sleep $SAMPLE_SECRET & ps -u | grep sleep
[1] 8181
tlater      8181  0.0  0.0 227256  1336 pts/2    SN   21:54   0:00 sleep 20
```
Some modules seem to use shell scripts to feed values provided via `passwordFile` or similar to their applications at runtime (with constructs like `SECRETKEY="$(head -n1 ${secretKey})"`). Often, these are then fed to `sed` to replace values in template files, or passed to `--password` arguments (which are often, but not always, arguably an upstream problem).

I'm not sure how widespread exactly this is, some way to search for occurrences of this would be nice. It's difficult because not all secrets are named `passwordFile` and there would be a lot of false positives if we simply pinged all modules that have such options. It's also hard to tell when this needs an upstream fix, but at least I'd argue `passwordFile` args should not be created for modules that cannot keep the secrets from being world-readable outside the nix store either.

I'd like to point out [replace-secret](https://search.nixos.org/packages?channel=21.11&show=replace-secret&from=0&size=50&sort=relevance&type=packages&query=replace-secret), which essentially exists to do this without leaking secrets.

For now, I believe at least these modules to do such things in 21.11 - I did not check if upstream have a better way of supplying secrets where applicable:

- [x] `nixos/modules/services/misc/gitea.nix` (@srhb @Ma27) - #156401
- [ ] `nixos/modules/services/web-servers/ttyd.nix` (@nagy @atopuzov) - tsl0922/ttyd#872
- [ ] `nixos/modules/services/networking/hans.nix`
- [x] `nixos/modules/services/networking/ddclient.nix` (@felschr) - #181197
- [ ] `nixos/modules/services/web-apps/photoprism.nix` https://github.com/photoprism/photoprism/pull/2302 #407100

There are also some modules that use bash heredocs and `printf` (notably, `nixos/modules/config/ldap.nix`), which I believe are safe, but could probably do with some comments to point this out.

I guess it will be fairly common though, since the requirement of passing secrets via files is somewhat more pronounced in NixOS, not always considered by upstreams, and leaking secrets via `ps` is an easy thing to overlook. Maybe we should consider some kind of support in `lib` for supplying secrets to applications to avoid things like this (and get more use out of systemd, which has some nice secret-passing functionality).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156400
