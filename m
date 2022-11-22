From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradingview: init at 1.0.10
Date: Tue, 22 Nov 2022 21:29:15 +0000
Message-ID: <179081.c1324258482@nixpkgs.nixlore.dev>
In-Reply-To: <179081@nixpkgs.nixlore.dev>
References: <179081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179081#issuecomment-1324258482
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I have to close this PR because TradingView did something in the version 1.0.17 (revision 28) which makes it incompatible with the stock Electron. 

It displays `(Error):Local service with contracts [tvd:tab-drag-handler] not registered, and remoting not configured. Instance can not be created.` message on strartup with an `Ok` button to close the app.

But there is a nice workaround - probably better than their official "desktop app" - just use a web shortcut in a Chromium:
1. Open https://www.tradingview.com/chart in Chromium.
2. Open threedot menu, select More Tools -> Create Shortcut... select a separate window and create the shortcut.
3. Then, because of their long-standing [chrome bug](https://bugs.chromium.org/p/chromium/issues/detail?id=118613), one needs to edit the shortcut Exec line by adding `--user-data-dir` and URL again like this:
`Exec=chromium --user-data-dir=/home/username/.config/google-chrome/TradingView --class=crx_fbamlndehdinmdbhpcihcihhmjmmpgjn https://www.tradingview.com/chart/` 
4. That will make a working shortcut for opening a separate browser window with its own icon in the taskbar, just like their original 'app'. And this one will be compatible forever.
