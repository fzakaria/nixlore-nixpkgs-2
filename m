From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.strings.toInt fails with zero padded integers
Date: Mon, 16 May 2022 05:46:32 +0000
Message-ID: <173228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173228
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Whenever the nixpkg core library's string `toInt` conversion function attempts to convert a string of an integer containing zero padding (ex: `00000123`), it results in a parse error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a REPL instance with `nix repl '<nixpkgs>'`
2. Evaluate the expression `pkgs.lib.strings.toInt "001"`

### Expected behavior
The expression should evaluate to the integer `1`.

### Current behavior
The expression causes the following error:
```console
error: [json.exception.parse_error.101] parse error at line 1, column 2: syntax error while parsing value - unexpected number literal; expected end of input
```
### Notify maintainers

@Profpatsch @eelco @grahamc @pierron (I grabbed these names from [here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/team-list.nix#L424) however I wasn't exactly sure if they are the right people to ping).

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32-gentoo-r1, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(lambda): `"nixpkgs-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/home/lambda/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173228
