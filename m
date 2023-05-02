From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: hangs on startup
Date: Tue, 02 May 2023 07:10:45 +0000
Message-ID: <229235.c1530992582@nixpkgs.nixlore.dev>
In-Reply-To: <229235@nixpkgs.nixlore.dev>
References: <229235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229235#issuecomment-1530992582
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing it from my own config instead of editing nixpkgs:
```
systemd.services."cage-tty1".wants = [ "dev-dri-card0.device" ];
systemd.services."cage-tty1".after = [ "dev-dri-card0.device" ];
```

While this fixes my immediate problem, I'd like to keep this issue open:
* it'd be nice if this worked out-of-the-box, but I guess that's hard
* verify why I couldn't find the proper logs initially
* document how to do the above better
