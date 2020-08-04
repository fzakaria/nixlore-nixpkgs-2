From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erlang_odbc not building correctly on OSX/darwin
Date: Tue, 04 Aug 2020 07:11:28 +0000
Message-ID: <94644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94644
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On OSX (Catalina, v. 10.15.5) the odbc erlang support is not correctly built.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -p unixODBC erlang_odbc` on Mac OS
2. Run `erl`
3. in the repl type `odbc:start().`
4. You'll get the exception "undefined function odbc:start/0"

**Expected behavior**
When following the steps above, `erl` should answer `ok`

**Additional context**
When building on the machine (with a local clone of nixpkgs) I noticed the following warning:

```
*********************************************************************
**********************  APPLICATIONS DISABLED  **********************
*********************************************************************

jinterface     : No Java compiler found
odbc           : ODBC library - link check failed
```

Also this is not a problem with NixOS. There everything is working as expected.

**Notify maintainers**
@sjmackenzie @couchemar @gleber 

**Metadata**

- system: `"x86_64-darwin"`
- host os: `Darwin 19.5.0, maxOS 10.15.5`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.7`
- channel($USER): `"nixpkgs-20.09pre236343.78215a8395f"`
- nixpkgs: `/Users/${USER}/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94644
