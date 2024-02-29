From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Thu, 29 Feb 2024 10:39:58 +0000
Message-ID: <245155.c1970858866@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-1970858866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the [notify_push README](https://github.com/nextcloud/notify_push), I would assume that it's not needed to pass the config.php. And I can't find anything indicating, that notify_push should indeed run on the same machine.

OK, interesting. In that case I'd consider it a bug that this depends on Nextcloud configuration.
Anyways, then I'd suggest we define all database options for notify_push a second time in this module including `dbpasswordFile` rather than copying these from the Nextcloud module. And `dbpasswordFile` should only contain the db password because we shouldn't advertise an approach where notify_push can read all of Nextcloud's secrets. WDYT @SuperSandro2000 @onny ?
