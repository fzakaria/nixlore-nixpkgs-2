From: "SeerLite" <SeerLite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg seems to override other gdk-pixbuf loaders
Date: Mon, 15 Sep 2025 18:54:58 +0000
Message-ID: <221017.c3293503264@nixpkgs.nixlore.dev>
In-Reply-To: <221017@nixpkgs.nixlore.dev>
References: <221017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221017#issuecomment-3293503264
X-GitHub-Login: SeerLite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rofi is another program affected by this. Programs launched from Rofi then inherit the environment variable. This causes issues when rendering the tray icon for Steam (only when launched from Rofi).

A workaround for this issue with Steam is using a wrapper script that unsets `GDK_PIXBUF_MODULE_FILE` before launching Steam.

[This thread from the Guix mailing list may be useful](https://yhetil.org/guix-bugs/yguh663q3wv.fsf@netpanic.org/), as they had the same issue but seemed to fix it by using a `GDK_PIXBUF_MODULE_FILES` (note the plural) variable AFAICT.

Related issue: #87774
