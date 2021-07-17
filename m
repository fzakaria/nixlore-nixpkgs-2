From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ferdi silently fails to connect to internal server
Date: Sat, 17 Jul 2021 22:40:48 +0000
Message-ID: <130509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130509
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ferdi can run without a Login by connecting to a server running on the local machine.
This server is started when `ferdi` is launched.
The internal server listen address is displayed in the terminal.

```
Starting local server on port 45569
info: serving app on http://pluto:45569
```
On Ferdi startup, there are `Login` and `Use Ferdi without an Account` buttons.
**The bug:** Clicking the latter produces no result.
In fact, if we launch Ferdi, open the developer console by pressing `Alt+Ctrl+I` and press the `Use Ferdi without an Account` button, the console will display the following error:
```
instrument.ts:158 POST http://127.0.0.1:45569/v1/auth/login net::ERR_CONNECTION_REFUSED
```
which is puzzling, since we saw above that the internal server is listening on `http://pluto:45569`.

Pointing a browser to this address shows a message `Internal Ferdi Server`, pointing to `http://127.0.0.1:45569` results in `Unable to connect`.

Turns out that in NixOS `/etc/hosts` contains:
```
127.0.0.1 localhost
::1 localhost
127.0.0.2 pluto
```
and somehow the internal server ends up listening on 127.0.0.**2** while the Ferdi frontend tries to connect to 127.0.0.**1**. 

This issue is therefore both a question to other NixOS Ferdi users and a possible bug report.

I found this to be an issue both in NixOS 20.09 and 21.05.
Ferdi: `/nix/store/pvyzr7zjvd17xrjw089bqpp22xhnyg79-ferdi-5.6.0-beta.6`

Issue also reported to Ferdi at: getferdi/sponsors-only#542

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA ferdi
2. ferdi
3. *click `Use Ferdi without an Account`*

**Expected behavior**
After clicking `Use Ferdi without an Account` Ferdi should be able to successfully contact the internal server.

**Notify maintainers**
@davidtwco @Ma27

**Metadata**
```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.196, NixOS, 21.05.git.913c5044147 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-20.09pre217261.a2e06fc3423"`
 - nixpkgs: `/var/nixpkgs-channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130509
