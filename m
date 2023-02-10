From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 10 Feb 2023 18:20:31 +0000
Message-ID: <213263.c1426174627@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1426174627
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although this is the driver for quite a lot of the tablets, it is not the driver for *all* of them.

Looks like it is now. I don’t see any downloads for other software:

list.mjs
```javascript
#!/usr/bin/env node

import { JSDOM } from "jsdom";

dispositionByDownload = {};

const index = await JSDOM.fromURL("https://www.xp-pen.com/download");
for (const itemLink of index.window.document.querySelectorAll("#productList > li > a")) {
  const item = await JSDOM.fromURL(itemLink.href);
  const downloads = [...item.window.document.querySelectorAll(".info_right_main")]
    .filter((section) => /Debian|Red Hat/.test(section.querySelector(".system").textContent))
    .flatMap((section) => [...section.querySelectorAll("a")].map((a) => a.href));

  for (const download of downloads) {
    const response = await fetch(download, { method: "head" });
    const disposition = response.headers.get("content-disposition");

    (devicesByDownload[disposition] ||= []).push(itemLink.textContent.trim());
  }
}

console.log(dispositionByDownload);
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
  ],
  'attachment; filename="XPPen-pentablet-3.2.3.220323-1.x86_64.deb"': [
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
  ],
  'attachment; filename="XPPen-pentablet-3.2.3.220323-1.x86_64.rpm"': [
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
> What should I do about the datadir?

I’d suggest whatever the normal behavior of the application is. If following the download instructions for multiple tablets just repeatedly installs the same application and reuses the same datadir, that’s what the Nix package should do.
