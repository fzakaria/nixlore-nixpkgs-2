From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard sync broken with both `xpra` and `xrdp`
Date: Tue, 02 Jan 2024 15:04:23 +0000
Message-ID: <250533.c1874141107@nixpkgs.nixlore.dev>
In-Reply-To: <250533@nixpkgs.nixlore.dev>
References: <250533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250533#issuecomment-1874141107
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally found the culprit [here](https://github.com/neutrinolabs/xrdp/blob/db70ce8b8d53f9206777d2ba5560c5ab83287599/sesman/chansrv/chansrv.c#L1709C5-L1709C47).

`xrdp-chansrv` is required for clipboard (and other features) to work and it uses hardcoded config path:
```
xrdp-sesman[45315]: Can't open config file /etc/xrdp/sesman.ini
```

So it seems the [patch](https://github.com/chvp/nixpkgs/blob/master/pkgs/applications/networking/remote/xrdp/dynamic_config.patch) needs to be updated but I don't have time to dig into it right now.

For anyone coming here, this is a workaround working for me, and it also resolves the slow initial connection issue.
```
environment.etc = {
  "xrdp/sesman.ini".source = "${config.services.xrdp.confDir}/sesman.ini";
};
```
