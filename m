From: "plfaucher" <plfaucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Tue, 03 Nov 2020 14:56:08 +0000
Message-ID: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637
X-GitHub-Login: plfaucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
20.09: The Mailspring package fails to start upon execution. It complains about a lack of libsecret when it is in fact packaged into the expression.

**To Reproduce**
Steps to reproduce the behavior:
1. open a terminal
2. execute `nix-shell -p mailspring --run mailspring`
3. A popup should appear with the following text "Mailspring could not store your password securely. Make sure you have libsecret installed and a keyring is present. For more information, visit http://support.getmailspring.com/hc/en-us/articles/115001875571"
4. The following error appears on the console upon closing the error popup
```
nix-shell -p mailspring --run mailspring

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:71:44: Invalid number for color value

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:72:44: Invalid number for color value

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:74:53: Invalid number for color value

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:75:53: Invalid number for color value

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:76:56: Invalid number for color value

(mailspring:2755): Gtk-WARNING **: 09:47:19.080: Theme parsing error: colors.css:77:65: Invalid number for color value
Running database migrations
App load time: 107ms

{"error":null}
Manual update check (updates.getmailspring.com/check/linux/x64/1.7.8-13635bcf/anonymous/stable) returned 204
{ [Error: The name org.freedesktop.secrets was not provided by any .service files]
  message:
   'The name org.freedesktop.secrets was not provided by any .service files' } { pluginIds: [] }
```
**Expected behavior**
The package should work

**Additional context**
We can see from [the expression](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/applications/networking/mailreaders/mailspring/default.nix#L39) that libsecret is packaged.

**Notify maintainers**
@toschmidt

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1500.edb26126d98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102637
