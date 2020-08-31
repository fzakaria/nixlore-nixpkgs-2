From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Mon, 31 Aug 2020 20:57:17 +0000
Message-ID: <96849.c684035762@nixpkgs.nixlore.dev>
In-Reply-To: <96849@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#issuecomment-684035762
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can use the resulting `vmware-view` executable to connect to `vdi.hsr.ch` (which uses a SWIVEL 2nd factor) and start a desktop session there. However, when I try to connect to `vdi.rj.ost.ch` (which uses Microsoft login with mandatory 2nd factor), it fails with
```
2020-08-31 22:52:54.612+02:00: vmware-view 7937| udpProxyLib: FECHostSocket_Specialise: failed to get desired receive bufsize: 425984, errno 115

2020-08-31 22:52:54.612+02:00: vmware-view 7937| udpProxyLib: socket 102 transition to state SYN_SENT, reason FECSocketDoConnect refCount 4

2020-08-31 22:52:54.627+02:00: vmware-view 7937| udpProxyLib: socket 102 transition to state CLOSED, reason FECSocketDoClose refCount 6

2020-08-31 22:52:54.627+02:00: vmware-view 7937| udpProxyLib: FECSocketDestroy: Destroying listen socket 102

XPCOMGlueLoad error for file /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/libmozsandbox.so:
/usr/lib/vmware/gcc/libstdc++.so.6: version `GLIBCXX_3.4.26' not found (required by /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/libmozsandbox.so)
Couldn't load XPCOM.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetLaunchItemsTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetTunnelConnectionTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetTunnelConnectionTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetUserGlobalPreferencesTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetUserGlobalPreferencesTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Removing left CdkGetLaunchItemsTask(DEAD) from combiner.
2020-08-31 22:52:55.629+02:00: vmware-view 7937| TaskCombiner: Combiner have 6 items left when it is freed.
```

(This is within the session launched by `nixpkgs-review pr 96849`. Maybe it works better when properly installed?)
