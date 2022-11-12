From: "Informatic" <Informatic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth update causes splashscreen to cover graphical session
Date: Sat, 12 Nov 2022 13:56:46 +0000
Message-ID: <200861.c1312483350@nixpkgs.nixlore.dev>
In-Reply-To: <200861@nixpkgs.nixlore.dev>
References: <200861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200861#issuecomment-1312483350
X-GitHub-Login: Informatic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like adding these options help:
```
# Prevents splashscreen from showing during switch
systemd.services.plymouth-start.restartIfChanged = false;

# Prevents plymouth-quit-wait hanging during switch
systemd.services.plymouth-quit-wait.restartIfChanged = false;
```
