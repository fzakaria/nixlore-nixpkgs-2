From: "onestay" <onestay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sun, 13 Dec 2026 21:43:25 +0000
Message-ID: <552103.c7680937826@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7680937826
X-GitHub-Login: onestay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to decouple services.stalwart.provision.enable from services.stalwart.admin.enable?

Currently using the provisioning also forces you to set `services.stalwart.admin.enable` which will set `STALWART_RECOVERY_ADMIN`. [The stalwart documentation itself says to](https://stalw.art/docs/auth/authorization/administrator/#first-and-recovery-administrators) "remove the variable once a regular administrator exists.".
This recovery admin also doesn't seem to have ip restrictions. So using the provisioning currently leaves a very privileged account permanently enabled.
