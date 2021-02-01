From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: nextcloud-setup attempts chgrp as non-privileged user
Date: Mon, 01 Feb 2021 23:29:09 +0000
Message-ID: <111573.c771233325@nixpkgs.nixlore.dev>
In-Reply-To: <111573@nixpkgs.nixlore.dev>
References: <111573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111573#issuecomment-771233325
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another item to add when fixing this:
My `/var/lib/nextcloud/data` turned out to be world-readable (`r-x`) which made Nextcloud complain when accessing its web interface for the first time - this should be fixed by the `nextcloud-setup-permissions` service as well.
