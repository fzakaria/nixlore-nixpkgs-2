From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-userdbd: add option to enable
Date: Mon, 11 Jul 2022 11:33:52 +0000
Message-ID: <180952.c1180299294@nixpkgs.nixlore.dev>
In-Reply-To: <180952@nixpkgs.nixlore.dev>
References: <180952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180952#issuecomment-1180299294
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks gotcha. It seems the account module that systemd ships is systemd-home but that only deals with user records in the home folder; not generic user records. Bit surprising to me!

On other Linux systems this would be handled via `pam_unix -> getspent(3) -> nss_systemd` but shadow _can't_ go through `nscd` (unless you want to do all your DNS resolutions as root 😨)
