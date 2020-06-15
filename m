From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Mon, 15 Jun 2020 17:42:01 +0000
Message-ID: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Mosh is having locale issues again (see: https://github.com/NixOS/nixpkgs/issues/38991). Reproduced on macOS, Fedora + nix, NixOS.
```
The locale requested by LANG=en_US.UTF-8 isn't available here.
Running `locale-gen en_US.UTF-8' may be necessary.

The locale requested by LANG=en_US.UTF-8 isn't available here.
Running `locale-gen en_US.UTF-8' may be necessary.

mosh-server needs a UTF-8 native locale to run.

Unfortunately, the local environment (LANG=en_US.UTF-8) specifies
the character set "US-ASCII",

The client-supplied environment (LANG=en_US.UTF-8) specifies
the character set "US-ASCII".

LANG=en_US.UTF-8
LANGUAGE=
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC="en_US.UTF-8"
LC_TIME="en_US.UTF-8"
LC_COLLATE="en_US.UTF-8"
LC_MONETARY="en_US.UTF-8"
LC_MESSAGES="en_US.UTF-8"
LC_PAPER="en_US.UTF-8"
LC_NAME="en_US.UTF-8"
LC_ADDRESS="en_US.UTF-8"
LC_TELEPHONE="en_US.UTF-8"
LC_MEASUREMENT="en_US.UTF-8"
LC_IDENTIFICATION="en_US.UTF-8"
LC_ALL=
Connection to 171.64.52.16 closed.
/nix/store/2ybqahg76fps4nnjslqi89j9y2zm4lql-mosh-1.3.2/bin/.mosh-wrapped: Did not find mosh server startup message. (Have you installed mosh on your server?)
```
**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.mosh  (on unstable) on both server/client
2. mosh server

**Expected behavior**
Mosh would work as it does outside of nix.
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
client
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.5`
 - channels(michael): `"home-manager, nixpkgs-20.09pre229671.9d0c3ffe678"`
 - channels(root): `"nixpkgs-20.09pre213040.f77e057cda6"`
 - nixpkgs: `/Users/michael/.nix-defexpr/channels/nixpkgs`
```
server
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-99-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(mjlbach): `"home-manager, nixpkgs-20.09pre229671.9d0c3ffe678"`
 - nixpkgs: `/home/mjlbach/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
mosh
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90523
