From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adguardhome service fails
Date: Wed, 12 Jan 2022 19:38:26 +0000
Message-ID: <154775.c1011388110@nixpkgs.nixlore.dev>
In-Reply-To: <154775@nixpkgs.nixlore.dev>
References: <154775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154775#issuecomment-1011388110
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, this should work as a workaround if you copy the appropriate values from your original (stateful) `/var/lib/AdGuardHome/AdGuardHome.yaml` (but it's untested):
```nix
  services.adguardhome.settings = {
    dns = {
      bind_host = "SET_TO_YOUR_DNS_IP";
      bootstrap_dns = "SET_TO_YOUR_BOOTSTRAP_DNS";
    };
};
```

As you can see in the original PR and the fix, the problem was that `services.adguardhome.settings` needs to describe a minimal *working* file for adguard, but an empty file does not work. It requires at least the two settings `dns.bind_host` and `dns.bootstrap_dns`.

The fix in #154791 is now to conditionally use `services.adguardhome.settings`, so that it does not try to build any config file if `cfg.settings` is an empty attrset (the default).
