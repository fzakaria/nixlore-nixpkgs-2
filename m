From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Wed, 06 Oct 2021 11:42:29 +0000
Message-ID: <140743.c936073286@nixpkgs.nixlore.dev>
In-Reply-To: <140743@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#issuecomment-936073286
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought postRun runs every time the service starts :upside_down_face:. The reason renew-hook was not used probably is that the certificates renewed by lego are first placed in /var/lib/acme/.lego/$domain/$hash and later (after the renew-hook has been executed) copied to /var/lib/acme/$domain so reloading services in renew-hook won't do anything.
