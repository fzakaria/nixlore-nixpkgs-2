From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud23: 23.0.8 -> 23.0.9, nextcloud24: 24.0.4 -> 24.0.5
Date: Sat, 10 Sep 2022 10:31:21 +0000
Message-ID: <190646.c1242698062@nixpkgs.nixlore.dev>
In-Reply-To: <190646@nixpkgs.nixlore.dev>
References: <190646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190646#issuecomment-1242698062
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... since I'm procrastinating anyways, I just found the cause: Nextcloud tries to recreate a custom DB user with the supplied DB user and generates a secure DB password. Apparently, the commit I linked above always alters the DB password for the MySQL user and because we set the "old" db password in override.config.php, so the db connection fails.

I think it was sheer luck that we haven't encountered this before because the regeneration (AFAIU) would've always happened if the DB user had elevated rights. Hence I'm inclined to patch away the entire behavior since it's inherently incompatible with how we manage Nextcloud in our module.

Also, I guess I'll report this as a bug to Nextcloud because always altering the db password of a user seems wrong to me.
