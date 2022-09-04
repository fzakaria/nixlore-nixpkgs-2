From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sun, 04 Sep 2022 00:02:33 +0000
Message-ID: <189635.c1236216443@nixpkgs.nixlore.dev>
In-Reply-To: <189635@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#issuecomment-1236216443
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, it is writable, and I'm running into stuff I can grok at:
```
machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0[   11.382551] nginx[921]: 2022/09/04 00:01:44 [error] 921#921: *8 FastCGI sent in stderr: "PHP message: PHP Fatal error:  Uncaught mysqli_sql_exception: No such file or directory in /nix/store/xy62178cl1ynk86qf2if97hcpr1nlygj-dolibarr-15.0.3/htdocs/core/db/mysqli.class.php:218
machine # 100  1218    0  1179  100    39   7315    241 --:--:-- --:--:-[   11.391545] nginx[921]: Stack trace:
machine # [   11.392370] nginx[921]: #0 /nix/store/xy62178cl1ynk86qf2if97hcpr1nlygj-dolibarr-15.0.3/htdocs/core/db/mysqli.class.php(218): mysqli->__construct()
machine # - --:--:--  7612
machine # [   11.398301] nginx[921]: #1 /nix/store/xy62178cl1ynk86qf2if97hcpr1nlygj-dolibarr-15.0.3/htdocs/core/db/mysqli.class.php(93): DoliDBMysqli->connect()
machine # [   11.410389] nginx[921]: #2 /nix/store/xy62178cl1ynk86qf2if97hcpr1nlygj-dolibarr-15.0.3/htdocs/core/lib/functions.lib.php(86): DoliDBMysqli->__construct()
```
