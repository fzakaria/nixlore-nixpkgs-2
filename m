From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Sun, 13 Jun 2021 21:23:31 +0000
Message-ID: <98050.c860272122@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-860272122
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still not working for me. I have the following relevant config:

```
services.avahi = {
  enable = true;
  nssmdns = true;
  publish = {
    enable = true;
    domain = true;
    addresses = true;
  };
};

networking = {
  useDHCP = false;
  useNetworkd = true;
  firewall.enable = lib.mkDefault false;
};
```

I can `resolvectl query` my local machine `.local`, but no other machine in the network:

```
resolvectl query othermachine.local
othermachine.local: resolve call failed: No appropriate name servers or networks for name found
```

It works however without `.local`. Why is that?

```
resolvectl query othermachine
othermachine: 10.0.0.13                                -- link: wlan0

-- Information acquired via protocol LLMNR/IPv4 in 115.9ms.
-- Data is authenticated: no
```

I'm on 21.05, so the fix mentioned above should be active?
