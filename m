From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki-bin doesn't pass command-line arguments through to underlying anki binary
Date: Wed, 09 Aug 2023 02:18:48 +0000
Message-ID: <248061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248061
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running the anki-bin binary `anki` (or underlying symlink `anki-bin`), command line arguments (e.g., `--syncserver`) aren't passed through.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `anki --syncserver`, `anki --help`, or any other arguments.
2. Note that these don't seem to do anything special (anki just runs as normal), while they used to on older versions of anki.
3. Run `ps aux | grep bin/anki` and note that the process doesn't have any arguments.
4. Confirm this via `/proc/$PID/cmdline`

### Expected behavior
Anki should run with the provided command-line arguments.

### Additional context
Tracing through the various commands on my system, `anki` appears to call
- bubblewrap on `/nix/store/31yflcq6f9zwlp2fhsbid965xz2r89gw-anki-bin-2.1.65-init "$@"`, which calls
- `exec /nix/store/3287x22j45w4hh4iiy5hkczn476lh2yv-anki-wrapper.sh "$@"`, which calls
- `exec /nix/store/pnmh8x6dz2yxl4walays4sjqsc8d6zbz-anki-bin-2.1.65/bin/anki` (which is a binary)

So it looks like that last step is dropping the arguments.  Oddly, it looks like [the wrapper creation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/anki/bin.nix#L61) is supposed to pass the commandLineArgs through (at least, I assume that's just a platform-independent way to do that).  I can dig in more tomorrow, but this is as far as I got.

### Notify maintainers

@mahmoudk1000 @Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.20, NixOS, 23.11 (Tapir), 23.11pre494976.7c67f006ea0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248061
