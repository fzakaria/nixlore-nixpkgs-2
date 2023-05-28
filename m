From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: add environment config
Date: Sun, 28 May 2023 18:40:03 +0000
Message-ID: <234652.c1566225460@nixpkgs.nixlore.dev>
In-Reply-To: <234652@nixpkgs.nixlore.dev>
References: <234652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234652#issuecomment-1566225460
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what I currently do. However, I don't think that's ideal:

Cage is [specifically documented](https://github.com/cage-kiosk/cage/wiki/Configuration#environment-variables) as receiving config via environment (more so than via arguments actually), consequently I believe having that config in the module is reasonable for completeness. There are already some modules that also do this, so it's not without precedence.

Relatedly, I wanted to use the module to run a device in kiosk mode, which didn't work without WLR_LIBINPUT_NO_DEVICES. So I thought it would be a nice bonus to make that aspect easily discoverable in the module, without adding a specific option for it or making it an opinionated default in a way that's annoying to change.

All of that said, I don't  feel particularly strongly about this change. If nobody agrees it's a good idea, I'll just stick to the `systemd.` route :)
