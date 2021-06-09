From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss: `Schema version is wrong, please upgrade the database.` after upgrade from 20.09 to 21.05
Date: Wed, 09 Jun 2021 14:24:01 +0000
Message-ID: <126374.c857738884@nixpkgs.nixlore.dev>
In-Reply-To: <126374@nixpkgs.nixlore.dev>
References: <126374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126374#issuecomment-857738884
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running ` sudo -u tt_rss /nix/store/hzawk0frm2s1gz1y1cfcni1kkp06hn9r-php-with-extensions-7.4.18/bin/php /var/lib/tt-rss/update.php  --update-schema` seems to have fixed this.

Some Context: before the update i had the line `  systemd.services.tt-rss.serviceConfig.ExecStart = lib.mkForce "${pkgs.php}/bin/php /var/lib/tt-rss/update_daemon2.php";` in my configuration as it seemed to be necesary before. disabling this override resulted in a similar error :
![image](https://user-images.githubusercontent.com/115218/121373669-8ff12400-c93f-11eb-83f7-acac73fcf825.png)
