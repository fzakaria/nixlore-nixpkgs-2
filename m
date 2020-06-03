From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Wed, 03 Jun 2020 10:25:32 +0000
Message-ID: <89392.c638105662@nixpkgs.nixlore.dev>
In-Reply-To: <89392@nixpkgs.nixlore.dev>
References: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392#issuecomment-638105662
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could fail horribly if one used a customized PHP for the fpm pool and than that the cron job used the ini file with a non-customized PHP and pulled the ini-file from a customized one.

Better way would be to configure the PHP to contain all the settings and use the extended PHP package in both places.

Edit: This should be inside of the nextcloud module.
