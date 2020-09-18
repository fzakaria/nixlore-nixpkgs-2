From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 18 Sep 2020 00:45:42 +0000
Message-ID: <93305.c694580020@nixpkgs.nixlore.dev>
In-Reply-To: <93305@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#issuecomment-694580020
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the use of `ExecStartPre=` (as a `str`) this breaks configs using it as a `str`, or using `preStart=`. The error is:
```
The option `systemd.services.postfix.serviceConfig.ExecStartPre' has conflicting definitions, in `/nix/store/pb48ks5whk0sk5nn5602m6xw307vjbaj-nixpkgs-patched/nixos/modules/system/boot/systemd.nix' and `/nix/store/pb48ks5whk0sk5nn5602m6xw307vjbaj-nixpkgs-patched/nixos/modules/services/mail/postfix.nix'.
```
Such option merging conflict happens regularly to me and others https://github.com/NixOS/nixpkgs/pull/97371
So this does not concern only this PR (though at least it may be more user friendly to set `services.postfix`'s `ExecStartPre=` as a `listOf str`). One general solution could be to modify the merging of systemd unit options to merge `str` and `listOf str` into `listOf str`. Or at least also make `preStart=` generate an `ExecStartPre=` which is a `listOf str`.
