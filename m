From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add listenAddresses
Date: Thu, 12 Aug 2021 03:46:49 +0000
Message-ID: <131962.c897326317@nixpkgs.nixlore.dev>
In-Reply-To: <131962@nixpkgs.nixlore.dev>
References: <131962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131962#issuecomment-897326317
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:

```
{
  services.nginx.virtualHosts."example.com" = {
    listen = [
      { addr = "1.2.3.4"; port = 80; ssl = false; }
      { addr = "1.2.3.4"; port = 443; ssl = true; }
      { addr = "[[1:2:3::4]"; port = 80; ssl = false; }
      { addr = "[[1:2:3::4]"; port = 443; ssl = true; }
    ];
  };
}
```

after:

```
{
  services.nginx.virtualHosts."example.com" = {
    forceSSL = true;
    listenAddresses = [ "1.2.3.4" "[1:2:3::4]" ];
  };
}
```

Setting values in "listen" currently requires knowing if SSL is enabled and if onlySSL is set. This makes it simpler as the module is already able to figure out the ports it needs, this allows setting just the addresses and have the module add the right ports per address.
