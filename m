From: "fullykubed" <fullykubed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE hangs when using brscan5 backend with certain scanners
Date: Tue, 01 Mar 2022 04:27:51 +0000
Message-ID: <162304.c1055003096@nixpkgs.nixlore.dev>
In-Reply-To: <162304@nixpkgs.nixlore.dev>
References: <162304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162304#issuecomment-1055003096
X-GitHub-Login: fullykubed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there are some errors in the syslog as well:

```text
x2022-02-28T21:30:50.263 5265888552 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36240).                                                                                                         x
x2022-02-28T21:30:50.265 5265890652 saned@58-127.0.0.1:6566-127.0.0.1:36240.service saned[318890] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:30:50.266 5265890836 saned@58-127.0.0.1:6566-127.0.0.1:36240.service saned[318890] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:30:50.266 5265890859 saned@58-127.0.0.1:6566-127.0.0.1:36240.service saned[318890] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:30:50.321 5265945856 saned@58-127.0.0.1:6566-127.0.0.1:36240.service saned[318890] DEBUG saned exiting                                                                                             x
x2022-02-28T21:30:50.323 5265947779 init.scope systemd[1] INFO saned@58-127.0.0.1:6566-127.0.0.1:36240.service: Deactivated successfully.                                                                         x
x2022-02-28T21:31:44.892 5320517480 systemd-udevd.service systemd-udevd[326047] ERROR /nix/store/760c3b028xnjq52yfvk61m5xbky0l4v2-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'          x
x2022-02-28T21:31:54.241 5329865929 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36242).                                                                                                         x
x2022-02-28T21:31:54.243 5329868051 saned@59-127.0.0.1:6566-127.0.0.1:36242.service saned[326286] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:31:54.243 5329868237 saned@59-127.0.0.1:6566-127.0.0.1:36242.service saned[326286] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:31:54.243 5329868263 saned@59-127.0.0.1:6566-127.0.0.1:36242.service saned[326286] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:31:54.299 5329924392 saned@59-127.0.0.1:6566-127.0.0.1:36242.service saned[326286] DEBUG saned exiting                                                                                             x
x2022-02-28T21:31:54.301 5329926482 init.scope systemd[1] INFO saned@59-127.0.0.1:6566-127.0.0.1:36242.service: Deactivated successfully.                                                                         x
x2022-02-28T21:32:06.737 5342361929 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36244).                                                                                                         x
x2022-02-28T21:32:06.739 5342364330 saned@60-127.0.0.1:6566-127.0.0.1:36244.service saned[327901] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:32:06.739 5342364489 saned@60-127.0.0.1:6566-127.0.0.1:36244.service saned[327901] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:32:06.739 5342364512 saned@60-127.0.0.1:6566-127.0.0.1:36244.service saned[327901] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:33:30.971 5426595977 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36246).                                                                                                         x
x2022-02-28T21:33:30.973 5426598259 saned@61-127.0.0.1:6566-127.0.0.1:36246.service saned[329792] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:33:30.973 5426598522 saned@61-127.0.0.1:6566-127.0.0.1:36246.service saned[329792] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:33:30.973 5426598548 saned@61-127.0.0.1:6566-127.0.0.1:36246.service saned[329792] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:33:30.982 5426607511 saned@61-127.0.0.1:6566-127.0.0.1:36246.service saned[329792] DEBUG saned exiting                                                                                             x
x2022-02-28T21:33:30.983 5426607956 init.scope systemd[1] INFO saned@61-127.0.0.1:6566-127.0.0.1:36246.service: Deactivated successfully.                                                                         x
x2022-02-28T21:33:41.556 5437181017 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36248).                                                                                                         x
x2022-02-28T21:33:41.558 5437183063 saned@62-127.0.0.1:6566-127.0.0.1:36248.service saned[329990] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:33:41.558 5437183264 saned@62-127.0.0.1:6566-127.0.0.1:36248.service saned[329990] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:33:41.558 5437183289 saned@62-127.0.0.1:6566-127.0.0.1:36248.service saned[329990] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:33:41.612 5437237454 saned@62-127.0.0.1:6566-127.0.0.1:36248.service saned[329990] DEBUG saned exiting                                                                                             x
x2022-02-28T21:33:41.614 5437239308 init.scope systemd[1] INFO saned@62-127.0.0.1:6566-127.0.0.1:36248.service: Deactivated successfully.                                                                         x
x2022-02-28T21:33:51.876 5447501479 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36250).                                                                                                         x
x2022-02-28T21:33:51.878 5447503376 saned@63-127.0.0.1:6566-127.0.0.1:36250.service saned[330164] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:33:51.878 5447503553 saned@63-127.0.0.1:6566-127.0.0.1:36250.service saned[330164] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:33:51.878 5447503575 saned@63-127.0.0.1:6566-127.0.0.1:36250.service saned[330164] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:33:52.147 5447771765 saned@63-127.0.0.1:6566-127.0.0.1:36250.service saned[330164] DEBUG saned exiting                                                                                             x
x2022-02-28T21:33:52.147 5447772294 init.scope systemd[1] INFO saned@63-127.0.0.1:6566-127.0.0.1:36250.service: Deactivated successfully.                                                                         x
x2022-02-28T21:34:17.108 5472733542 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36252).                                                                                                         x
x2022-02-28T21:34:17.110 5472735659 saned@64-127.0.0.1:6566-127.0.0.1:36252.service saned[331276] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:34:17.111 5472735894 saned@64-127.0.0.1:6566-127.0.0.1:36252.service saned[331276] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:34:17.111 5472735916 saned@64-127.0.0.1:6566-127.0.0.1:36252.service saned[331276] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:35:43.714 5559339416 user@1000.service sudo[335629] STATS     jack : TTY=pts/1 ; PWD=/home/jack/downloads/1.2.9/data/opt/brother/scanner/brscan5 ; USER=root ; COMMAND=/run/current-system/sw/bin/nx
x2022-02-28T21:55:37.813 6753438140 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36254).                                                                                                         x
x2022-02-28T21:55:37.815 6753440515 saned@65-127.0.0.1:6566-127.0.0.1:36254.service saned[375766] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:55:37.816 6753440888 saned@65-127.0.0.1:6566-127.0.0.1:36254.service saned[375766] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:55:37.816 6753440931 saned@65-127.0.0.1:6566-127.0.0.1:36254.service saned[375766] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:55:37.871 6753495832 saned@65-127.0.0.1:6566-127.0.0.1:36254.service saned[375766] DEBUG saned exiting                                                                                             x
x2022-02-28T21:55:37.873 6753497883 init.scope systemd[1] INFO saned@65-127.0.0.1:6566-127.0.0.1:36254.service: Deactivated successfully.                                                                         x
x2022-02-28T21:57:09.485 6845110209 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36256).                                                                                                         x
x2022-02-28T21:57:09.488 6845113616 saned@66-127.0.0.1:6566-127.0.0.1:36256.service saned[377466] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T21:57:09.489 6845113827 saned@66-127.0.0.1:6566-127.0.0.1:36256.service saned[377466] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T21:57:09.489 6845113850 saned@66-127.0.0.1:6566-127.0.0.1:36256.service saned[377466] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T21:57:09.545 6845170328 saned@66-127.0.0.1:6566-127.0.0.1:36256.service saned[377466] DEBUG saned exiting                                                                                             x
x2022-02-28T21:57:09.547 6845172425 init.scope systemd[1] INFO saned@66-127.0.0.1:6566-127.0.0.1:36256.service: Deactivated successfully.                                                                         x
x2022-02-28T22:10:19.462 7635087054 systemd-udevd.service systemd-udevd[410827] ERROR /nix/store/zllvgdiwrnnysw2a4j4pqayr8bfq6cps-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'          x
x2022-02-28T22:10:32.951 7648576640 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36258).                                                                                                         x
x2022-02-28T22:10:32.954 7648578908 saned@67-127.0.0.1:6566-127.0.0.1:36258.service saned[411140] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T22:10:32.954 7648579111 saned@67-127.0.0.1:6566-127.0.0.1:36258.service saned[411140] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T22:10:32.954 7648579144 saned@67-127.0.0.1:6566-127.0.0.1:36258.service saned[411140] DEBUG init: access granted to jack@127.0.0.1                                                                    x
x2022-02-28T22:10:33.009 7648634571 saned@67-127.0.0.1:6566-127.0.0.1:36258.service saned[411140] DEBUG saned exiting                                                                                             x
x2022-02-28T22:10:33.011 7648636516 init.scope systemd[1] INFO saned@67-127.0.0.1:6566-127.0.0.1:36258.service: Deactivated successfully.                                                                         x
x2022-02-28T22:11:30.950 7706575480 saned@60-127.0.0.1:6566-127.0.0.1:36244.service saned[327901] DEBUG saned exiting                                                                                             x
x2022-02-28T22:11:30.956 7706581471 user@1000.service systemd[4753] STATS app-gnome-simple\x2dscan-327271.scope: Consumed 3.097s CPU time.                                                                        x
x2022-02-28T22:11:30.957 7706582078 init.scope systemd[1] INFO saned@60-127.0.0.1:6566-127.0.0.1:36244.service: Deactivated successfully.                                                                         x
x2022-02-28T22:11:30.957 7706582268 init.scope systemd[1] INFO saned@60-127.0.0.1:6566-127.0.0.1:36244.service: Consumed 547ms CPU time, received 320B IP traffic, sent 7.5K IP traffic.                          x
x2022-02-28T22:11:39.572 7715196870 init.scope systemd[1] INFO Started Scanner Service (127.0.0.1:36260).                                                                                                         x
x2022-02-28T22:11:39.574 7715199293 saned@68-127.0.0.1:6566-127.0.0.1:36260.service saned[412859] DEBUG saned (AF-indep+IPv6+systemd) from sane-backends 1.0.32 starting up                                       x
x2022-02-28T22:11:39.574 7715199487 saned@68-127.0.0.1:6566-127.0.0.1:36260.service saned[412859] DEBUG check_host: access by remote host: 127.0.0.1                                                              x
x2022-02-28T22:11:39.574 7715199514 saned@68-127.0.0.1:6566-127.0.0.1:36260.service saned[412859] DEBUG init: access granted to jack@127.0.0.1    
```
