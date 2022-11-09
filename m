From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Wed, 09 Nov 2022 12:43:16 +0000
Message-ID: <197188.c1308695314@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1308695314
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to switch to Dark theme, see https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1290755831.

For the slowness, please try killing nautilus and opening a debug inspector:

```
pkill nautilus
GTK_DEBUG=interactive nautilus
```

Then, in it, you find a CSS section at the top. Click it and paste the following CSS snippet. You may need to toggle the ⏸️ button for it to apply:

```css
.view picture {filter: none;}
```
