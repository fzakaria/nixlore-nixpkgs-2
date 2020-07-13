From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Mon, 13 Jul 2020 08:49:42 +0000
Message-ID: <89392.c657417353@nixpkgs.nixlore.dev>
In-Reply-To: <89392@nixpkgs.nixlore.dev>
References: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392#issuecomment-657417353
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting the following, in spite of maxUploadSize being set to 16G:
```
systemd[1]: Starting nextcloud-cron.service...
php[43203]: PHP Fatal error:  Allowed memory size of 134217728 bytes exhausted (tried to allocate 20480 bytes) in /rpool/nextcloud/store-apps/mail/vendor/pear-pear.horde.org/Horde_Mail/Horde/Mail/Rfc822/List.php on line 323
Nextcloud[43203]: {"reqId":"zZveIu4jbm36qnOZAWgB","level":3,"time":"2020-07-13T08:37:20+00:00","remoteAddr":"","user":"--","app":"PHP","method":"","url":"--","message":"Allowed memory size of 134217728 bytes exhausted (tried to allocate 20480 bytes) at /rpool/nextcloud/store-apps/mail/ven>
php[43203]: PHP Fatal error:  Allowed memory size of 134217728 bytes exhausted (tried to allocate 20480 bytes) in /rpool/nextcloud/store-apps/mail/vendor/pear-pear.horde.org/Horde_Mail/Horde/Mail/Rfc822/List.php on line 238
systemd[1]: nextcloud-cron.service: Main process exited, code=exited, status=255/EXCEPTION
```
So the memory limit does seem to be 128M instead of 16G, and the changes in this PR did fix that issue. What I don't understand at this point is why what @aanderse said doesn't seem to be the case:

>Actually reading through the code this already uses the custom php package which should include the proper ini.

Will investigate soon.
