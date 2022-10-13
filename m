From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Thu, 13 Oct 2022 09:50:34 +0000
Message-ID: <185714.c1277346598@nixpkgs.nixlore.dev>
In-Reply-To: <185714@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#issuecomment-1277346598
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sciencentistguy We wouldn't even be able to upgrade this to 2.38.0, for example [this](https://github.com/WebKit/WebKit/blob/6ce9e6ed5d1ace67854008229aef5db10347dc4f/Source/WebKit/UIProcess/Notifications/glib/NotificationService.cpp#L34)
```
#include <gio/gdesktopappinfo.h>
```
is not available on Darwin. And the absence of `webkitgtk` on Darwin doesn't really matter in the presence of `darwin.apple_sdk.frameworks.WebKit`.
