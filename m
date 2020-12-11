From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix wait_for_window() when X is running as non-root
Date: Fri, 11 Dec 2020 22:40:20 +0000
Message-ID: <106686.c743464347@nixpkgs.nixlore.dev>
In-Reply-To: <106686@nixpkgs.nixlore.dev>
References: <106686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106686#issuecomment-743464347
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it's fixed now.  I switched from sddm to lightdm as the representative for `XAUTHORITY=/home/alice/.Xauthority`.

sddm seems to have some unrelated problem on master where it stops the session before it finishes starting up.  I don't want to block this wait_for_window() fix on figuring out what's wrong with sddm at the moment.
