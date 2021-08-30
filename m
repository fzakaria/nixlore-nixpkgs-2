From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipv6calc: 2.2.0 -> 3.2.0
Date: Mon, 30 Aug 2021 16:09:49 +0000
Message-ID: <136168.c908472886@nixpkgs.nixlore.dev>
In-Reply-To: <136168@nixpkgs.nixlore.dev>
References: <136168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136168#issuecomment-908472886
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some databases a license is [required](https://www.ip2location.com/database/ip2location). They provide free databases called  "IP2Location™ LITE". Those are licensed under CC-BY-SA, require a specific acknowledgment and have lower data accuracy than the licensed DBs. E.g., 

```bash
]$ ./bin/ip2location -d /home/fab/geo-location/IP2LOCATION-LITE-DB1.BIN -p 80.219.53.100 -e country_name
"country_name"
"Switzerland"
```

I don't think that we should ship those DBs and leave it up to the user to decide which one to use. From a `ipv6calc` point of view this is somehow an inconvenience as lookups are only backed by built-in data.
