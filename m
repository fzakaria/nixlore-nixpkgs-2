From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pentablet: Unify packages?
Date: Sun, 29 Jan 2023 00:55:19 +0000
Message-ID: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I began packaging the user space driver for the XPPen [Artist 12 (2nd Generation)](https://www.xp-pen.com/download-749) drawing tablet and noticed that it’s already been packaged as [`xp-pen-deco-01-v2-driver`](https://github.com/NixOS/nixpkgs/pull/182218) named after a different device.

It appears that many devices are covered by the same software:

list.mjs
```javascript
#!/usr/bin/env node

import { JSDOM } from "jsdom";

const prefix = "/download/file/id/1936/";
const devicesByDownload = {};

const index = await JSDOM.fromURL("https://www.xp-pen.com/download");
for (const itemLink of index.window.document.querySelectorAll("#productList > li > a")) {
  const item = await JSDOM.fromURL(itemLink.href);
  const downloadLink = item.window.document.querySelector(`a[href^="${prefix}"]`);

  if (downloadLink) {
    const response = await fetch(downloadLink.href, { method: "head" });
    const disposition = response.headers.get("content-disposition");

    (devicesByDownload[disposition] ||= []).push(itemLink.textContent.trim());
  }
}

console.log(devicesByDownload);
```
```console
$ ./list.mjs
{
  'attachment; filename="XPPen-pentablet-3.2.3.220323-1.x86_64.tar.gz"': [
    'Artist Pro 16',
    'Artist 24 Pro',
    'Artist 22R Pro',
    'Artist 22E Pro',
    'Artist 22 Pro',
    'Artist 16 Pro',
    'Artist 15.6 Pro',
    'Artist 13.3 Pro',
    'Artist 12 Pro',
    'Artist 24',
    'Artist 22 (2nd Generation)',
    'Artist 15.6',
    'Artist 16 (2nd Generation)',
    'Artist 13 (2nd Generation)',
    'Artist 12 (2nd Generation)',
    'Artist 10 (2nd Generation)',
    'Artist 12',
    'Innovator 16',
    'Deco Pro SW/MW',
    'Deco Pro S/M',
    'Deco LW',
    'Deco L',
    'Deco MW',
    'Deco M',
    'Deco mini7W',
    'Deco mini7',
    'Deco mini4',
    'Deco 03',
    'Deco 02',
    'Deco 01 V2',
    'Deco 01',
    'Deco Fun',
    'Star G960S Plus',
    'Star G960S',
    'Star G960',
    'Star G640S',
    'Star G640',
    'Star G430S',
    'Star G430',
    'Star 06',
    'Star 05',
    'Star 03',
    'AC 19'
  ]
}
```
Notably this includes the [Star G430](https://www.xp-pen.com/download-46.html) for which [`xp-pen-g430-driver`](https://github.com/NixOS/nixpkgs/blob/9a3b37a7be70f1089d5beaed1e0c4dc9fb3a5bfe/pkgs/os-specific/linux/xp-pen-drivers/g430/default.nix) also exists using an older source.

Would a unification to `pentablet` be appropriate?

@virchau13, @IvarWithoutBones

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213263
