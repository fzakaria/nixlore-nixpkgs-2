From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty, discord and possibly more not rendering on x11 with dwm
Date: Fri, 04 Nov 2022 23:56:10 +0000
Message-ID: <188494.c1304345603@nixpkgs.nixlore.dev>
In-Reply-To: <188494@nixpkgs.nixlore.dev>
References: <188494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188494#issuecomment-1304345603
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so an update: the framework laptop uses 12th-gen intel integrate graphics, which seem to have problems at the moment (e.g. requiring a [gpu hang workaround](https://github.com/NixOS/nixos-hardware/blob/master/framework/12th-gen-intel/default.nix#L17)). I don't know if that factoid is related, to my problem, but it happens when I have:

```nix
services.xserver.videoDrivers = ["intel"];  # "intel" is bad, works with "modsetting"
```

the windows get updated, when I have "modstetting" **instead** of "intel". I have no idea why that is or what exactly these settings even do. Maybe somebody can explain and make it work with intel drivers. Thanks again @wentasah for trying to reproduce the error. If you or maybe @oxij  have an insights, I'd appreciate.
