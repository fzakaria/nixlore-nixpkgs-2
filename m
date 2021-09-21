From: "eunjibyte" <eunjibyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Joplin fails to open and recognize URLs
Date: Tue, 21 Sep 2021 00:21:30 +0000
Message-ID: <138769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138769
X-GitHub-Login: eunjibyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On NixOS stable with joplin-desktop unstable installed, Joplin fails to open URLs in Markdown and Rich Text editors. It also fails to recognize certain URLs in the Rich Text editor.

### Steps to reproduce
1. View a note with an existing hyperlink.
2. Enter the Markdown note view and:
	a. Click a link. Nothing happens, even in console.
	b. Ctrl-click a link. Nothing happens, even in console.
3. Enter the Rich Text editor, then ctrl-click a link. Nothing happens, even in console.
4. Stay in the Rich Text editor, then right-click a link and select "Open" from the context menu.
	a. Links ending in backslashes (and sometimes a TLD) generate context menus with only "Paste" and "Copy link address" options.
	b. Most links ending with a TLD only show the options above, plus "Cut" and "Copy".
	c. If the link doesn't end with the TLD or a backslash, the developer tools console should generate the following error:
```js
/nix/store/i158r0lhz…s/contextMenu.js:53
Uncaught (in promise) Error: No item with ID 51 // Note: ID = link text after the last backslash
    at /nix/store/i158r0lhz…s/contextMenu.js:53
    at Generator.next (<anonymous>)
    at fulfilled (/nix/store/i158r0lhz…ls/contextMenu.js:5)Resources
(anonymous)	@	/nix/store/i158r0lhz…s/contextMenu.js:53
fulfilled	@	/nix/store/i158r0lhz…ls/contextMenu.js:5
Promise.then (async)		
step		@	/nix/store/i158r0lhz…ls/contextMenu.js:7
(anonymous)	@	/nix/store/i158r0lhz…ls/contextMenu.js:8
__awaiter	@	/nix/store/i158r0lhz…ls/contextMenu.js:4
onAction	@	/nix/store/i158r0lhz…s/contextMenu.js:93
click		@	/nix/store/i158r0lhz…seContextMenu.js:75
apply		@	electron/js2c/renderer_init.js:107
(anonymous)	@	electron/js2c/renderer_init.js:83
(anonymous)	@	electron/js2c/renderer_init.js:83
(anonymous)	@	electron/js2c/renderer_init.js:103
emit		@	events.js:310
EventEmitter.emit	@	domain.js:482
onMessage	@	electron/js2c/renderer_init.js:91
```
### Expected behavior
These actions should load the URL in a new tab of my system's default browser:

1. Clicking a link in Markdown note view.
2. Ctrl-clicking a link in the Markdown note view or Rich Text editor
3. Opening a link via context menu in the Rich Text Editor

All links in the Rich Text editor should be openable via context menu.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
in NixOS
```console
- system: `"x86_64-linux"`
- host os: `Linux 5.4.122, NixOS, 20.09.4393.068984c00e0 (Nightingale)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.11`
- channels(user): `""`
- channels(root): `"nixos-20.09.4393.068984c00e0, nixos-hardware"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers
@hugoreeves

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: joplin-desktop
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138769
