From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim with ctrlp plugin unable to read/write temporary files
Date: Wed, 25 May 2022 06:21:55 +0000
Message-ID: <174420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174420
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have vim installed through home-manager along with the plugin ctrlp and others. When I configure a custom external command for CtrlP, only the root user is able to generate the file list.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vim with plugin ctrlp
2. Configure vim with the options
```
let g:ctrlp_user_command = {
	\'types': {
		\1: ['.git', '${pkgs.git}/bin/git ls-files --cached --exclude-standard --others' ],
	\},
	\'fallback': '${pkgs.findutils}/bin/find . -type f | ${pkgs.gnugrep}/bin/grep -v -e "\.tox/" -e "\.git/"'
\}
```
3. Open vim as a non-standard user and open the CtrlP panel

### Expected behavior
CtrlP is able to read the file list produced by the custom command above. When I run the command as root, this happens. However, as a non-root user the command will run in the background, but then CtrlP fails to see any results. In verbose output I am able to find that the temporary file CtrlP is trying to read is missing from the `/tmp` folder. I can manually create files in the tmpfolder as that user, however vim seems unable to create (or maybe to read) the files with the output

### Additional context
1. Works as root, so the configuration is solid
2. Fails as non-root, so there is something funny going on
3. ctrlp creates a tmpdir and pipes the output to `/tmp/<temp dir>/1` `.../2` etc for subsequent invocations. And that file is not being created when run as non-root, although the temp dir is created and with seemingly appropriate permissions.
4. I have used this configuration in other distros and in macOS and Windows and it works appropriately there
5. My personal configuration is in [this repo](https://github.com/greg-hellings/nixos-config)
6. Problem appears in both 21.11 and 22.05. I haven't tried older.

### Notify maintainers
@jonringer
@softinio
@teto

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174420
