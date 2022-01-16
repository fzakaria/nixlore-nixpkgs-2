From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Sun, 16 Jan 2022 22:40:50 +0000
Message-ID: <155207.c1013967365@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1013967365
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe freshclam could set some unit parameters to restart indefinitely on failures once it has been started for the first time, eg
>
> ```
> serviceConfig = {
>   Restart = "on-failure";
>   RestartSec = "5min";
> };
> ```
>
> the timer should retrigger every hour regardless. would that work?

It will still fail until you have working network and the restart triggers, it looks to me worse than just waiting for network-online.

I think clamav shouldn't fail if freshclam is not started, this is not because you have not updated the database **now** that you can't use clamav.

I'm thinking about situations where you would have a computer on a LAN without internet, or just offline, and that you need to scan files (obtained from usb or from the LAN with no net), if we want clamav to work in these cases, we should stop to prevent clamav to start if there is no internet access, thus removing the clamav <-> freshclam dependency in the service.
