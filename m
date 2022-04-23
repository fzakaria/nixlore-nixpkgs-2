From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `simplejson` fetch url is invalid
Date: Sat, 23 Apr 2022 21:41:19 +0000
Message-ID: <170018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170018
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python `simplejson` package tries to fetch https://github.com/simplejson/simplejson/archive/v3.17.6.tar.gz,
but the URL is ambiguous to GitHub, and does not point to the correct archive anymore.
```console
$ curl https://github.com/simplejson/simplejson/archive/v3.17.6.tar.gz
the given path has multiple possibilities: #<Git::Ref:0x00007fe8411bf8b0>, #<Git::Ref:0x00007fe8411c34d8>
```
using the URL https://github.com/simplejson/simplejson/archive/refs/tags/v3.17.6.tar.gz instead
e.g.
```console
$ nix-prefetch-url --name source --unpack https://github.com/simplejson/simplejson/archive/refs/tags/v3.17.6.tar.gz
path is '/nix/store/zwcqfczsl5i8nmkyihc8jr7asv0g0336-source'
1irlp5sakbdfcf717qmrx0r9rjlmwk0vza6zm3y55d32zw5c1cxg
```
works as expected.

### Notify maintainers
@fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170018
