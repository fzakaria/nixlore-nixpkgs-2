From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix unifi ExecStop= being incompatible with systemd
Date: Wed, 13 Oct 2021 18:47:33 +0000
Message-ID: <141547.c942613544@nixpkgs.nixlore.dev>
In-Reply-To: <141547@nixpkgs.nixlore.dev>
References: <141547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141547#issuecomment-942613544
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `Failed with result 'exit-code'.` the error you want to fix?

it is. that failure causes the activation script to report an error, which makes nixops spew rather badly during deployment. we can't reproduce the kill timeout here:
```
Oct 13 20:45:48 systemd[1]: Stopping UniFi controller daemon...
Oct 13 20:45:58 java[22457]: org.tuckey.web.filters.urlrewrite.UrlRewriteFilter INFO: destroy called
Oct 13 20:46:02 java[22457]: Exception in thread "Thread-17" java.lang.IllegalStateException: BeanFactory not initialized or already closed - call 'refresh' before accessing beans via the ApplicationContext
Oct 13 20:46:02 java[22457]:         at org.springframework.context.support.AbstractRefreshableApplicationContext.getBeanFactory(AbstractRefreshableApplicationContext.java:168)
Oct 13 20:46:02 java[22457]:         at org.springframework.context.support.AbstractApplicationContext.getBean(AbstractApplicationContext.java:1172)
Oct 13 20:46:02 java[22457]:         at com.ubnt.service.C.Ö00000(Unknown Source)
Oct 13 20:46:02 java[22457]:         at com.ubnt.ace.Launcher.Ò00000(Unknown Source)
Oct 13 20:46:02 java[22457]:         at java.lang.Thread.run(Thread.java:748)
Oct 13 20:46:02 systemd[1]: unifi.service: Deactivated successfully.
Oct 13 20:46:02 systemd[1]: Stopped UniFi controller daemon.
Oct 13 20:46:02 systemd[1]: unifi.service: Consumed 6min 48.266s CPU time, received 4.5M IP traffic, sent 2.6M IP traffic.
```

the upstream service file sets `TimeoutSec = 5min`, should we add that too?

edit: we didn't add sigterm as a success exit status because while that would squelch the error, it would also continue not "properly" shut down unifi (ie, until the main process actually exits). we haven't notice any problems stemming from this improper shutdown though, so if you like that solution more that's probably an option too
