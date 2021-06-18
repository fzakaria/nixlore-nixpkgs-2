From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound module: forward-zone generated incorrectly
Date: Fri, 18 Jun 2021 21:24:16 +0000
Message-ID: <127386.c864282413@nixpkgs.nixlore.dev>
In-Reply-To: <127386@nixpkgs.nixlore.dev>
References: <127386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127386#issuecomment-864282413
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, whoops that would have been a smart thing to share immediately :smile: 

I've stripped out instead of commented some items which I ended up removing for debugging purposes. E.g. local-data is actually used for a pi-hole-esque blocklist
```
{
  services.unbound = {
    enable = true;
    settings.server.access-control = [
      "127.0.0.0/24 allow"
      "192.168.0.0/24 allow"
      "192.168.1.0/24 allow"
    ];

    settings.forward-zone = [{
      name = ".";
      forward-addr = [
        "1.1.1.1@853#cloudflare-dns.com"
      ];
    }];
    settings.domain-insecure = [ "\"lan\""];
    settings.local-zone = [
      "\"lan.\" static"
    ];
    settings.local-data = [
    ];
  };
}
```
