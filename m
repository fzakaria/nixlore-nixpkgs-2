From: "rkitover" <rkitover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need guidance for fixing dict network dictionary lookup for users properly.
Date: Wed, 20 Oct 2021 13:59:02 +0000
Message-ID: <142363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142363
X-GitHub-Login: rkitover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On other Linux distributions, when you install a package for the `dictd` distribution, you do not have to run a `dictd` server to get dictionary lookups from `dict.org` using the `dict` utility.

The default config file `/etc/dict/dict.conf` contains:

```
server dict.org
```
, and this does lookups in The Collaborative International Dictionary of English, WordNet  and Moby Thesaurus II.

On NixOS this file is not installed, and running, for example, `dict potato` returns:

```
'dict.conf' doesn't specify any dict server
```

`strace` indicates that it is looking in `/etc/dict.conf` and `$HOME/.dictrc`.

Putting the above configuration into `$HOME/.dictrc` makes the `dict` client work as expected.

So while this is not a major issue, and adding a wiki page about this may be sufficient, most users would just want a dictionary lookup tool, that works by default, without any of the server software.

It would be nice to be able to specify the default lookup databases and servers in config as well, and I could do that probably, but at the very least it would be nice to get the default working behavior.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre323695.9aeeb7574fb"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/142363
