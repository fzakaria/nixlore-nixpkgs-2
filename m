From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.5.8 -> 10.5.10
Date: Sun, 09 May 2021 13:25:45 +0000
Message-ID: <122132.c835807818@nixpkgs.nixlore.dev>
In-Reply-To: <122132@nixpkgs.nixlore.dev>
References: <122132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122132#issuecomment-835807818
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, needed remove symlink loop.
```
l ./result/lib/galera/
того 1,8M
dr-xr-xr-x 2 root root    4 янв  1  1970 .
dr-xr-xr-x 5 root root    5 янв  1  1970 ..
lrwxrwxrwx 1 root root    1 янв  1  1970 galera -> .
-r-xr-xr-x 1 root root 3,0M янв  1  1970 libgalera_smm.so
```
after patch:
```
l ./result/lib/galera
итого 1,5K
dr-xr-xr-x 2 root root  3 янв  1  1970 .
dr-xr-xr-x 3 root root  4 янв  1  1970 ..
lrwxrwxrwx 1 root root 19 янв  1  1970 libgalera_smm.so -> ../libgalera_smm.so

```
