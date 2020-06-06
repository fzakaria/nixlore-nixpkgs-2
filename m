From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: context menus stop working after opening an URL from the command line
Date: Sat, 06 Jun 2020 21:14:27 +0000
Message-ID: <89701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89701
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When Firefox is already open, launching an URL by running `firefox $URL` at the command line results in menus and context menus in Firefox bugging. A context menu may be opened exactly one additional time after doing this, and then all future attempts to open menus result in the menu flickering for a second and closing. This can only be rectified by restarting Firefox.

**To Reproduce**
1. Launch firefox with `MOZ_WEBRENDER=1 MOZ_ACCELERATED=1 firefox` at a terminal. Close the terminal. Open a few tabs.
2. Open a new terminal and run `MOZ_WEBRENDER=1 MOZ_ACCELERATED=1 firefox https://example.com/`.
3. Right click on the page. The context menu opens. Close the context menu.
4. Right click on the page again. The context menu opens for an instant, flickering, and closes again. All future attempts to open the context menu result in this. The menu button also stops working; all forms of menus stop working and only flicker for an instant.

Window manager is i3.

**Notify maintainers**
@eelco @andir

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2059.05a32d8e771"`
 - channels(hugo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89701
