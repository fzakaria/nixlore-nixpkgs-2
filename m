From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris Battle.net Install fails due to `curl`.
Date: Fri, 03 Feb 2023 14:56:56 +0000
Message-ID: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi. I'm trying to install Battle.net with Lutris and I am getting a curl error:
```
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
```
I sought help on Matrix and was told:
```
File a bug on nixpkgs and let the Lutris maintainers help you
It should not be using its own vendored libcurl
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `pkgs.lutris` to `configuration.nix`.
2. Start lutris.
3. Install Battle.net from lutris.

### Expected behavior
Battle.net installs successfully.

### Additional context
I get this log:
```
lutris-wrapper: /home/tom/.local/share/lutris/runtime/winetricks/winetricks
Started initial process 71302 from /home/tom/.local/share/lutris/runtime/winetricks/winetricks --unattended arial
Start monitoring process.
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Github down? version '' doesn't appear to be a valid version
------------------------------------------------------
Executing mkdir -p /home/tom/Games
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20220411-next - sha256sum: 50b745d7f46ead56fd0c9e6d753d53ea0ae368c988434c25d65fec66307e5d4f with wine-5.12-15601-g091f6fe77fd (Staging) and WINEARCH=win64
Executing w_do_call arial
Executing mkdir -p /home/tom/Games
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Executing load_arial 
Executing cd /home/tom/.cache/winetricks/corefonts
Downloading https://mirrors.kernel.org/gentoo/distfiles/arialb32.exe to /home/tom/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
Executing cd /home/tom/.cache/winetricks/corefonts
Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arialb32.exe to /home/tom/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arialb32.exe failed
------------------------------------------------------
Monitored process exited.
Initial process has exited (return code: 256)
Exit with return code 256
```
### Notify maintainers

@Madouura

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2179.0218941ea68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214375
