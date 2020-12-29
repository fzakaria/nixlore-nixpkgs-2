From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Tue, 29 Dec 2020 12:59:32 +0000
Message-ID: <106857.c752066507@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-752066507
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't read this in detail, but I wonder if using a systemd target is the right thing. Starting a target twice will not start the dependent services twice if I understand correctly.

This is correct, however it is not an issue in this case. The target is only required to solve issues on that first start, where the account directory doesn't exist. Subsequent renewals won't have any issues so long as this target has been reached at least once.
