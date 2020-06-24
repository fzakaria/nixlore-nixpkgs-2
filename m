From: "calebmer" <calebmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Cannot_install_CouchDB_on_MacOS_because_Mozilla=E2=80=99s_Spide?= =?utf-8?q?rMonkey_isn=E2=80=99t_available?=
Date: Wed, 24 Jun 2020 15:40:46 +0000
Message-ID: <91415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91415
X-GitHub-Login: calebmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Developer environments that need CouchDB can’t use Nixpkgs to install CouchDB on MacOS because it has a dependency on Mozilla’s SpiderMonkey which currently isn’t available on MacOS.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p couchdb2` (on MacOS)

**Expected behavior**
Should be able to build CouchDB and SpiderMonkey on MacOS.

**Actual behavior**
```
error: Package ‘spidermonkey-1.8.5’ in /nix/store/703hwbmbn3rwqnbr2ai1js3ww9fg30p0-nixpkgs-20.09pre230446.a84cbb60f02/nixpkgs/pkgs/development/interpreters/spidermonkey/1.8.5.nix:71 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

**Notify maintainers**
- `couchdb2`: @timor @fpletz (from git history)
- `spidermonkey-1.8.5`: @goibhniu

**Metadata**
```
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/ilxms1l63v0a0nyrxk1sgxrawzfykh14-DarwinTools-1
  /nix/store/ly65hj4nrx5ds28kvkrkbc9xyd8alrz9-nix-info
copying path '/nix/store/ilxms1l63v0a0nyrxk1sgxrawzfykh14-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/ly65hj4nrx5ds28kvkrkbc9xyd8alrz9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(calebmer): `"nixpkgs-20.09pre230446.a84cbb60f02"`
 - nixpkgs: `/Users/calebmer/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91415
