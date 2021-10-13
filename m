From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix unifi ExecStop= being incompatible with systemd
Date: Wed, 13 Oct 2021 18:38:10 +0000
Message-ID: <141547.c942606005@nixpkgs.nixlore.dev>
In-Reply-To: <141547@nixpkgs.nixlore.dev>
References: <141547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141547#issuecomment-942606005
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble reproducing the issue, maybe because I tested this cherry-picked ontop of 21.05.

Without this patch:

```
$ systemctl stop unifi.service
...
Stopping UniFi controller daemon...
2021-10-13 20:21:12,739 main ERROR Error processing element InMemoryAppender ([Appenders: null]): CLASS_NOT_FOUND
2021-10-13 20:21:15,169 main ERROR Unable to locate appender "InMemoryAppender" for logger config "root"
org.tuckey.web.filters.urlrewrite.UrlRewriteFilter INFO: destroy called
unifi.service: Main process exited, code=exited, status=143/n/a
unifi.service: Failed with result 'exit-code'.
Stopped UniFi controller daemon.
unifi.service: Consumed 6h 11min 42.251s CPU time, read 2.2G from disk, written 14.5G to disk, received 1.7G IP traffic, sent 1.3G IP traffic.
```

With this patch:

```
Stopping UniFi controller daemon...
2021-10-13 20:26:43,604 main ERROR Error processing element InMemoryAppender ([Appenders: null]): CLASS_NOT_FOUND
2021-10-13 20:26:47,747 main ERROR Unable to locate appender "InMemoryAppender" for logger config "root"
unifi.service: State 'stop-sigterm' timed out. Killing.
unifi.service: Killing process 830448 (java) with signal SIGKILL.
unifi.service: Killing process 830799 (mongod) with signal SIGKILL.
unifi.service: Killing process 830453 (java) with signal SIGKILL.
unifi.service: Killing process 830454 (java) with signal SIGKILL.
unifi.service: Killing process 830455 (java) with signal SIGKILL.
unifi.service: Killing process 830456 (java) with signal SIGKILL.
unifi.service: Killing process 830464 (VM Thread) with signal SIGKILL.
unifi.service: Killing process 830465 (Reference Handl) with signal SIGKILL.
unifi.service: Killing process 830466 (Finalizer) with signal SIGKILL.
unifi.service: Killing process 830469 (n/a) with signal SIGKILL.
unifi.service: Killing process 830470 (C2 CompilerThre) with signal SIGKILL.
unifi.service: Killing process 830471 (C2 CompilerThre) with signal SIGKILL.
unifi.service: Killing process 830472 (C1 CompilerThre) with signal SIGKILL.
unifi.service: Killing process 830474 (VM Periodic Tas) with signal SIGKILL.
unifi.service: Killing process 830564 (n/a) with signal SIGKILL.
unifi.service: Killing process 830565 (NioBlockingSele) with signal SIGKILL.
unifi.service: Killing process 830757 (db-server) with signal SIGKILL.
unifi.service: Killing process 830800 (n/a) with signal SIGKILL.
unifi.service: Killing process 830801 (n/a) with signal SIGKILL.
unifi.service: Killing process 830802 (n/a) with signal SIGKILL.
unifi.service: Killing process 830803 (n/a) with signal SIGKILL.
unifi.service: Killing process 830812 (n/a) with signal SIGKILL.
unifi.service: Killing process 830813 (n/a) with signal SIGKILL.
unifi.service: Killing process 830814 (n/a) with signal SIGKILL.
unifi.service: Killing process 830815 (mongod) with signal SIGKILL.
unifi.service: Killing process 830816 (n/a) with signal SIGKILL.
unifi.service: Killing process 830817 (mongod) with signal SIGKILL.
unifi.service: Killing process 830818 (n/a) with signal SIGKILL.
unifi.service: Killing process 830819 (n/a) with signal SIGKILL.
unifi.service: Killing process 830820 (n/a) with signal SIGKILL.
unifi.service: Killing process 830821 (n/a) with signal SIGKILL.
unifi.service: Killing process 830864 (n/a) with signal SIGKILL.
unifi.service: Killing process 830865 (n/a) with signal SIGKILL.
unifi.service: Killing process 830866 (n/a) with signal SIGKILL.
unifi.service: Killing process 830867 (n/a) with signal SIGKILL.
unifi.service: Killing process 830868 (n/a) with signal SIGKILL.
unifi.service: Killing process 830870 (n/a) with signal SIGKILL.
unifi.service: Killing process 830872 (n/a) with signal SIGKILL.
unifi.service: Killing process 830873 (n/a) with signal SIGKILL.
unifi.service: Killing process 830876 (n/a) with signal SIGKILL.
unifi.service: Killing process 830877 (n/a) with signal SIGKILL.
unifi.service: Killing process 830878 (n/a) with signal SIGKILL.
unifi.service: Killing process 830879 (n/a) with signal SIGKILL.
unifi.service: Killing process 830880 (n/a) with signal SIGKILL.
unifi.service: Killing process 830908 (n/a) with signal SIGKILL.
unifi.service: Killing process 830910 (n/a) with signal SIGKILL.
unifi.service: Killing process 830912 (n/a) with signal SIGKILL.
unifi.service: Killing process 830916 (n/a) with signal SIGKILL.
unifi.service: Killing process 830936 (n/a) with signal SIGKILL.
unifi.service: Killing process 830937 (n/a) with signal SIGKILL.
unifi.service: Killing process 830942 (n/a) with signal SIGKILL.
unifi.service: Killing process 830943 (n/a) with signal SIGKILL.
unifi.service: Killing process 830944 (n/a) with signal SIGKILL.
unifi.service: Killing process 830945 (n/a) with signal SIGKILL.
unifi.service: Killing process 830947 (n/a) with signal SIGKILL.
unifi.service: Killing process 830948 (n/a) with signal SIGKILL.
unifi.service: Killing process 830950 (n/a) with signal SIGKILL.
unifi.service: Killing process 830951 (n/a) with signal SIGKILL.
unifi.service: Killing process 830953 (n/a) with signal SIGKILL.
unifi.service: Killing process 830979 (n/a) with signal SIGKILL.
unifi.service: Killing process 830987 (n/a) with signal SIGKILL.
unifi.service: Killing process 831026 (n/a) with signal SIGKILL.
unifi.service: Killing process 831028 (n/a) with signal SIGKILL.
unifi.service: Killing process 831029 (n/a) with signal SIGKILL.
unifi.service: Killing process 831061 (n/a) with signal SIGKILL.
unifi.service: Killing process 831064 (n/a) with signal SIGKILL.
unifi.service: Killing process 831066 (n/a) with signal SIGKILL.
unifi.service: Killing process 831067 (n/a) with signal SIGKILL.
unifi.service: Killing process 831068 (n/a) with signal SIGKILL.
unifi.service: Killing process 831071 (n/a) with signal SIGKILL.
unifi.service: Killing process 831072 (n/a) with signal SIGKILL.
unifi.service: Killing process 831073 (n/a) with signal SIGKILL.
unifi.service: Killing process 831077 (n/a) with signal SIGKILL.
unifi.service: Killing process 831082 (NioBlockingSele) with signal SIGKILL.
unifi.service: Killing process 831083 (n/a) with signal SIGKILL.
unifi.service: Killing process 831084 (n/a) with signal SIGKILL.
unifi.service: Killing process 831085 (n/a) with signal SIGKILL.
unifi.service: Killing process 831086 (n/a) with signal SIGKILL.
unifi.service: Killing process 831087 (n/a) with signal SIGKILL.
unifi.service: Killing process 831088 (n/a) with signal SIGKILL.
unifi.service: Killing process 831089 (n/a) with signal SIGKILL.
unifi.service: Killing process 831091 (n/a) with signal SIGKILL.
unifi.service: Killing process 831092 (n/a) with signal SIGKILL.
unifi.service: Killing process 831093 (n/a) with signal SIGKILL.
unifi.service: Killing process 831094 (n/a) with signal SIGKILL.
unifi.service: Killing process 831095 (n/a) with signal SIGKILL.
unifi.service: Killing process 831096 (n/a) with signal SIGKILL.
unifi.service: Killing process 831132 (n/a) with signal SIGKILL.
unifi.service: Killing process 831135 (n/a) with signal SIGKILL.
unifi.service: Killing process 831136 (n/a) with signal SIGKILL.
unifi.service: Killing process 831137 (n/a) with signal SIGKILL.
unifi.service: Killing process 831139 (n/a) with signal SIGKILL.
unifi.service: Killing process 831140 (n/a) with signal SIGKILL.
unifi.service: Killing process 831142 (n/a) with signal SIGKILL.
unifi.service: Main process exited, code=killed, status=9/KILL
unifi.service: Failed with result 'timeout'.
Stopped UniFi controller daemon.
unifi.service: Consumed 4min 42.348s CPU time, read 4.0M from disk, written 0B to disk, received 592.2K IP traffic, sent 489.7K IP traffic.
```

Is `Failed with result 'exit-code'.` the error you want to fix?
