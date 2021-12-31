From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collectd cannot be installed on non x86_64-linux because of xen
Date: Fri, 31 Dec 2021 05:56:15 +0000
Message-ID: <148961.c1003278353@nixpkgs.nixlore.dev>
In-Reply-To: <148961@nixpkgs.nixlore.dev>
References: <148961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148961#issuecomment-1003278353
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I guess you can get it to build with just the plugins you need using an overlay like:

```
final: prev: {
  collectd = prev.collectd.override {
    enabledPlugins = [
      "network"
      "sensors"
    ];
  };
}
```

Edit: I still think we should disable `xencpu` until that is available on `aarch64` though
