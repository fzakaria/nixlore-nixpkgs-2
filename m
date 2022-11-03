From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Thu, 03 Nov 2022 11:28:50 +0000
Message-ID: <199029.c1301964553@nixpkgs.nixlore.dev>
In-Reply-To: <199029@nixpkgs.nixlore.dev>
References: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029#issuecomment-1301964553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But `su - mastodon` is not possible, it gives the error `This account is currently not available.`

This is default for almost all service users because they have no login shell. Use ``sudo -u mastodon bash``

> sudo inherits PATH from the user you are coming from?

This is wrong. Sudo resets all path like variables like PATH and PYTHON PATH. Also inheriting needs to be turned on explicitly and PATH mist always ve inherited explicitly.

---

Other services like nextcloud include a wrapper that sudos to the right user. This should be added for mastodon, too.
