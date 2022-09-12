From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `php81.extensions.oci8` does not work on a specific computer
Date: Mon, 12 Sep 2022 10:26:14 +0000
Message-ID: <190905.c1243532086@nixpkgs.nixlore.dev>
In-Reply-To: <190905@nixpkgs.nixlore.dev>
References: <190905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190905#issuecomment-1243532086
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested on another same computer, everything works out of the box, here's the commands I did: 

1. Download of the [flake.nix](https://gist.github.com/drupol/aa54c05ed75b6b742c778371b5d742c7) file:
```
$ wget https://gist.githubusercontent.com/drupol/aa54c05ed75b6b742c778371b5d742c7/raw/33f4eff2cf8bfe21b75282e859a03a35854369df/flake.nix
--2022-09-12 12:08:51--  https://gist.githubusercontent.com/drupol/aa54c05ed75b6b742c778371b5d742c7/raw/33f4eff2cf8bfe21b75282e859a03a35854369df/flake.nix
Resolving gist.githubusercontent.com (gist.githubusercontent.com)... 185.199.110.133, 185.199.111.133, 185.199.108.133, ...
Connecting to gist.githubusercontent.com (gist.githubusercontent.com)|185.199.110.133|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 715 [text/plain]
Saving to: ‘flake.nix’

flake.nix                                            100%[=====================================================================================================================>]     715  --.-KB/s    in 0s

2022-09-12 12:08:52 (26.4 MB/s) - ‘flake.nix’ saved [715/715]
```

2. Launch of `nix develop`
```
$ nix develop .
warning: creating lock file '/home/devlin/test/flake.lock'
Linux lw210274669 5.15.0-39-generic x86_64
 12:10:09 up 4 days, 15:28,  1 user,  load average: 3.81, 2.85, 1.93
```

3. Get the path of oci8.so by looking at the current php configuration:
```
$ php -i | less
```

4. Find the path to the `oci8` extension file:
```
$ cat /nix/store/lklpc9c5i3dd2pjl5skjgqzhd8d6xf4m-php-with-extensions-8.1.9/lib/php.ini
extension=/nix/store/7j65kdpn0394qjki2k1xambp1pbgfwi3-php-bcmath-8.1.9/lib/php/extensions/bcmath.so
extension=/nix/store/b5a7dzshw0r7hpm8wbnrr4jmm1v49vz4-php-calendar-8.1.9/lib/php/extensions/calendar.so
extension=/nix/store/rhx00lqgw47sfl54fa0x1zqbcn74ngza-php-curl-8.1.9/lib/php/extensions/curl.so
extension=/nix/store/jbwmr1d2y2fjk340i4x2mxih65wil53d-php-ctype-8.1.9/lib/php/extensions/ctype.so
extension=/nix/store/hpv0p6cvg575v53yk5p7kmii2r7xag4q-php-dom-8.1.9/lib/php/extensions/dom.so
extension=/nix/store/2x9ysgw0clivlyshv41fyf9m58h0xjx5-php-exif-8.1.9/lib/php/extensions/exif.so
extension=/nix/store/vizwsnpbj3fq5w65z3cjag5abv1a3vi1-php-fileinfo-8.1.9/lib/php/extensions/fileinfo.so
extension=/nix/store/jvq6innsy18cxgvaxklxhc8800f5lsba-php-filter-8.1.9/lib/php/extensions/filter.so
extension=/nix/store/h0i13vy9hr4aq6jq2j0k961k1nh45831-php-ftp-8.1.9/lib/php/extensions/ftp.so
extension=/nix/store/axchmyckda774k6yh6xf1hrxlflsb6jd-php-gd-8.1.9/lib/php/extensions/gd.so
extension=/nix/store/89m4ypicc9y0bm4vwkklhjznd3nfxpll-php-gettext-8.1.9/lib/php/extensions/gettext.so
extension=/nix/store/ih53ppw30fq0kpfh8qvgd0fdi13wnvlw-php-gmp-8.1.9/lib/php/extensions/gmp.so
extension=/nix/store/5h603cpj87v34sjv1ywzxfbhg15gjq0i-php-iconv-8.1.9/lib/php/extensions/iconv.so
extension=/nix/store/8srfvcbvp3vpsrymq8xrqf7wvk5qdsny-php-intl-8.1.9/lib/php/extensions/intl.so
extension=/nix/store/vrlw28x40ijlz6ixd1rrgg0r6awdyaff-php-ldap-8.1.9/lib/php/extensions/ldap.so
extension=/nix/store/bk5n8arr8zfdw5q0vriawanyrh17j6kh-php-mbstring-8.1.9/lib/php/extensions/mbstring.so
extension=/nix/store/8y030bld2rwky7pfzy5969v1h6x097kj-php-mysqlnd-8.1.9/lib/php/extensions/mysqlnd.so
extension=/nix/store/vrbhvcnajrr69pqvi1an39da5nsbkckg-php-mysqli-8.1.9/lib/php/extensions/mysqli.so
zend_extension=/nix/store/vvy640n32995svznwk6fcv16isi4kvh6-php-opcache-8.1.9/lib/php/extensions/opcache.so
extension=/nix/store/iaq5jv16jx1nh91nvnbidj54w62g7qvn-php-openssl-8.1.9/lib/php/extensions/openssl.so
extension=/nix/store/l1gq8w1wgqmw753hckrnq6wcsn1hp49l-php-pcntl-8.1.9/lib/php/extensions/pcntl.so
extension=/nix/store/qcw34pirgm4hms30fgp1qn67ckaz7kwa-php-pdo-8.1.9/lib/php/extensions/pdo.so
extension=/nix/store/j5gvk57sgc213j29gilmk974imn1a109-php-pdo_mysql-8.1.9/lib/php/extensions/pdo_mysql.so
extension=/nix/store/4hcz2h4drkf9skz6xh4l6gnvrr91j9z6-php-pdo_odbc-8.1.9/lib/php/extensions/pdo_odbc.so
extension=/nix/store/wk6i2nc4crdmbb30i64zhf04nw7rpidd-php-pdo_pgsql-8.1.9/lib/php/extensions/pdo_pgsql.so
extension=/nix/store/fkmp3w0hf5fd508wjfx2nhavrvnsw0z0-php-pdo_sqlite-8.1.9/lib/php/extensions/pdo_sqlite.so
extension=/nix/store/pivy72j1yqi1yws3wgr8yd1l1n42d2ga-php-pgsql-8.1.9/lib/php/extensions/pgsql.so
extension=/nix/store/y3w4pnmq9j56q14sw77xp1l4pic9dkg4-php-posix-8.1.9/lib/php/extensions/posix.so
extension=/nix/store/lczw7z9z3vn6zzd6y94ywdz2zlah7i54-php-readline-8.1.9/lib/php/extensions/readline.so
extension=/nix/store/c5hyiqkcp4xkk0jfbx1s6qa373ibvlzd-php-session-8.1.9/lib/php/extensions/session.so
extension=/nix/store/5wbs8c1wldnmpxk94lh2dvzdlbqlbdpq-php-simplexml-8.1.9/lib/php/extensions/simplexml.so
extension=/nix/store/g24af6z75zzwrh78pml9y7xw7x9gjpac-php-sockets-8.1.9/lib/php/extensions/sockets.so
extension=/nix/store/j9f8a2sj6mn42gdr6zsg8d66wsx3ir17-php-soap-8.1.9/lib/php/extensions/soap.so
extension=/nix/store/3lz0szqqir44x0aydh4pqanvddwkqv7n-php-sodium-8.1.9/lib/php/extensions/sodium.so
extension=/nix/store/jkrhy26g3q17pzvjw39vd9ddicv92myr-php-sqlite3-8.1.9/lib/php/extensions/sqlite3.so
extension=/nix/store/sjn6nwfrg5krhplc22saqy75xab362vl-php-tokenizer-8.1.9/lib/php/extensions/tokenizer.so
extension=/nix/store/kh4ydgn1x0w8qbwz9cb1qsbgkh30dwfp-php-xmlreader-8.1.9/lib/php/extensions/xmlreader.so
extension=/nix/store/957rx5h5hj74v47vm0zqbhbh2pvkrdwg-php-xmlwriter-8.1.9/lib/php/extensions/xmlwriter.so
extension=/nix/store/a5nvm1innfncn93mchqjyznjlf8sjdq5-php-zip-8.1.9/lib/php/extensions/zip.so
extension=/nix/store/xkcgspnm6pjy96gxbqv3dcd44vg7jc3y-php-zlib-8.1.9/lib/php/extensions/zlib.so
extension=/nix/store/zc48n35alr5jwfdbp6zl0cb7i4yyy5sw-php-imap-8.1.9/lib/php/extensions/imap.so
extension=/nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so
```

5. Run `ldd` on that file:
```
$ ldd /nix/store/5jhrmmpig5xbg4qs55bj6r5n4ggv9mna-php-oci8-3.0.1/lib/php/extensions/oci8.so
	linux-vdso.so.1 (0x00007ffd57fe4000)
	libclntsh.so.19.1 => /nix/store/z85jlm70dx0vxg1w3717vv9lk1vg9gjz-oracle-instantclient-19.3.0.0.0-lib/lib/libclntsh.so.19.1 (0x00007fa3d7200000)
	libc.so.6 => /nix/store/fz54faknl123dimzz6jsppw193lx2mip-glibc-2.35-163/lib/libc.so.6 (0x00007fa3d6ff6000)
	libnnz19.so => /nix/store/z85jlm70dx0vxg1w3717vv9lk1vg9gjz-oracle-instantclient-19.3.0.0.0-lib/lib/libnnz19.so (0x00007fa3d6800000)
	libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007fa3db3d7000)
	libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007fa3db2ee000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007fa3db2e9000)
	libnsl.so.1 => /lib/x86_64-linux-gnu/libnsl.so.1 (0x00007fa3db2cd000)
	librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007fa3db2c8000)
	libaio.so.1 => /nix/store/3zrka5asncrijgwbzspcpz5kigrrfciw-libaio-0.3.112/lib/libaio.so.1 (0x00007fa3d6ff1000)
	libresolv.so.2 => /lib/x86_64-linux-gnu/libresolv.so.2 (0x00007fa3d6fdd000)
	/lib64/ld-linux-x86-64.so.2 (0x00007fa3db424000)
	libclntshcore.so.19.1 => /nix/store/z85jlm70dx0vxg1w3717vv9lk1vg9gjz-oracle-instantclient-19.3.0.0.0-lib/lib/libclntshcore.so.19.1 (0x00007fa3d6200000)
```

6. Verify the Nix store:
```
$ nix-store --verify --check-contents
reading the Nix store...
checking path existence...
checking link hashes...
checking store hashes...
$
```

7. Display kernel information
``` 
$ uname -a
Linux lw210274669 5.15.0-39-generic #42-Ubuntu SMP Thu Jun 9 23:42:32 UTC 2022 x86_64 GNU/Linux
$
```

8. Run php -v to check if every extension are loaded properly... 
``` php -v
PHP 8.1.9 (cli) (built: Aug  2 2022 13:02:24) (ZTS)
Copyright (c) The PHP Group
Zend Engine v4.1.9, Copyright (c) Zend Technologies
    with Zend OPcache v8.1.9, Copyright (c), by Zend Technologies
```

As you can see here, everything is fine, not any single issue.

The only differences with the 2 computers is the following:
On the machine where it fails, Ubuntu has been upgraded from 18.04 to 22.04.
On the machine where it works, Ubuntu 22.04 has been freshly installed and not upgrade has been made.
