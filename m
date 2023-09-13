From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: dynamic user and loadcredential
Date: Wed, 13 Sep 2023 19:39:26 +0000
Message-ID: <254555.c1718212027@nixpkgs.nixlore.dev>
In-Reply-To: <254555@nixpkgs.nixlore.dev>
References: <254555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254555#issuecomment-1718212027
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go:

```
Sep 13 12:37:51 raisin systemd[1]: Started CloudFlare Dynamic DNS Client.
Sep 13 12:37:51 raisin cfdyndns-start[3255909]: raisin.hosts.mickens.us (72.209.157.122 -> 136.34.115.157)...
Sep 13 12:37:51 raisin systemd[1]: cfdyndns.service: Deactivated successfully.
Sep 13 12:37:51 raisin systemd[1]: cfdyndns.service: Consumed 53ms CPU time, received 11.4K IP traffic, sent 2.0K IP traffic.
```

with:

```nix
{
    # ...
    sops.secrets."cf-apitoken-mickens_us" = {
      sopsFile = ../../secrets/encrypted/cf-apitoken-mickens_us;
      format = "binary";
    };
    services.cfdyndns = {
      enable = true;
      apiTokenFile = config.sops.secrets."cf-apitoken-mickens_us".path;
      records = [ "raisin.hosts.mickens.us" ];
    };
    # ...
}
```

Seems like it's probably good to merge.
