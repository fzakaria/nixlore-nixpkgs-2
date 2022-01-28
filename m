From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Fri, 28 Jan 2022 07:16:46 +0000
Message-ID: <151642.c1023948154@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-1023948154
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Call me paranoid, but I'm uncomfortable with this - Navidrome doesn't need access to anything else in `/etc`.

Could we not do something like this instead? I use it for other modules ([example](https://github.com/vs49688/nix-repo/blob/06fdafa4d987a8f001954e113356019011818e68/modules/services/mailpump.nix#L65)), and it works fine:
```nix
      BindReadOnlyPaths = [
        builtins.storeDir
        "/etc/resolv.conf"
        "/etc/ssl/certs"
        "/etc/static/ssl/certs"
      ];
```
