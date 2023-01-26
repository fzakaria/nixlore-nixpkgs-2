From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs crashing frequently in non-interactive sessions
Date: Thu, 26 Jan 2023 02:31:36 +0000
Message-ID: <212695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212695
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On NixOS 22.11, emacs is crashing frequently in non-interactive sessions.

Sometimes, emacs also crashes in interactive sessions, although this is not noticeable (it's probably a background process that is crashing, not the main emacs one?).

This can be easily seen by inspecting the kernel logs during a build of `emacs-gtk` or `notmuch`.

### Steps To Reproduce

Build `emacs-gtk` or `notmuch` and observe the crashes of the `emacs` process in the kernel logs.

### Expected behavior

I didn't expect `emacs` to crash.

### Additional context

The crash is due to the following emacs bug: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=58956
There is a corresponding debian package bug: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1017711

The fix is this upstream patch: https://git.savannah.gnu.org/cgit/emacs.git/commit/?id=25b4cec31d580353995d87fe19ae4dab6e6e37de

I have applied that patch locally and have verified it to fix the issue on NixOS.

### Notify maintainers

@lovek323 @jwiegley @adisbladis @matthewbauer @Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 22.11 (Raccoon), 22.11.git.3762ad54cd3`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212695
