From: "CaptainSpof" <CaptainSpof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.bismuth: 2.3.0 -> 3.0.0
Date: Mon, 28 Mar 2022 11:40:50 +0000
Message-ID: <165383.c1080546024@nixpkgs.nixlore.dev>
In-Reply-To: <165383@nixpkgs.nixlore.dev>
References: <165383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165383#issuecomment-1080546024
X-GitHub-Login: CaptainSpof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to this version broke my plugin. The windows aren't tilling. 

Are there any more manual steps required? Like clearing a cache.

After looking around for log I found:

```
Mar 28 13:32:36 daftop kwin_wayland_wrapper[1931]: kwin_scripting: Component failed to load:   (file:///run/current-system/sw/share/kwin/scripts/bismuth/contents/ui/main.qml:35:5: TrayItem is not a type
Mar 28 13:32:36 daftop kwin_wayland_wrapper[1931]:             scriptRoot.controller.drop();
Mar 28 13:32:36 daftop kwin_wayland_wrapper[1931]:         ^)
```

Looking at the changes, there is a mention to removing the system tray. The current-system version is a link to bismuth 3.0. So it make sense that the type is not found. But I don't know how to go further to debug this issue.

Edit: mentioning @pasqui23 (sorry I don't know if the notification still work on a closed issue)
