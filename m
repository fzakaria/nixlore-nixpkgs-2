From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: get_iplayer (and possibly other Perl programs) does not start on Mac OS, due to long shebang line
Date: Sun, 22 Jan 2023 11:05:42 +0000
Message-ID: <212080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212080
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Mac OS appears to have a bug where a very long shebang line seemingly causes the OS to fall back and execute the script file in a default shell (not sure which, probably `/bin/sh`, but it’s not important).

Since Nix appears to wrap Perl scripts with a very long shebang line which includes one `-I` flag for every Perl package dependency of the program, this triggers this bug in (at least) the `get_iplayer` command, and causes running it to generate some nonsense errors:
```
/nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/.get_iplayer-wrapped: line 26: package: command not found
/nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/.get_iplayer-wrapped: line 27: my: command not found
/nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/.get_iplayer-wrapped: line 28: my: command not found
/nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/.get_iplayer-wrapped: /nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/get_iplayer: line 29: syntax error near unexpected token `('
/nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/.get_iplayer-wrapped: /nix/store/h5k6klc22m8cyv9zw8i6h7h61q6y5ism-perl5.36.0-get_iplayer-3.27/bin/get_iplayer: line 29: `$version_text = sprintf("v%.2f", $version) unless $version_text;'
```
However, the very long shebang line is not actually needed, because Nix also seems to take something of a belt-and-braces approach to doing this wrapping (again, in the case of `get_iplayer` at least, I’m not sure about other programs) where a wrapper script sets the `PERL5LIB` environment variable as appropriate for each dependency before `exec`ing the Perl script. Doing some very inadvisable hacking in my Nix store to just shorten down the shebang line to `#!/nix/store/7rm7caxckcl5w230468m84gvmjw2cncb-perl-5.36.0/bin/perl` alone made `get_iplayer` run fine (at least for what I needed to use it for – I haven’t extensively tested).

It seems to me that on Darwin at least the shebang line trick should not be used since `PERL5LIB` is set.

### Steps To Reproduce

Run the `get_iplayer` command in a `nix-shell -p get_iplayer` on Mac OS.

### Expected behavior

The program should start without errors.

### Additional context

The `get_iplayer` package is also a few version behind – the latest tag is 3.31, as of writing, but Nix is still on 3.27.

### Notify maintainers

Sorry, I can’t find the GitHub account of the relevant person.

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - channels(dpk): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212080
