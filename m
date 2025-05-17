From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Sat, 17 May 2025 02:23:46 +0000
Message-ID: <118628.c2887981362@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-2887981362
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm this is back, sometimes gets fixed by running cups-browsed manually or restarting random systemd services.

This fix based on the PR above seems to work:

```
  system.nssDatabases.hosts = lib.mkMerge [
    (lib.mkBefore [ "mds4_minimal [NOTFOUND=return]" ])
    (lib.mkAfter [ "mdns4" ])
  ];
```

of course, assuming your network is ipv4
