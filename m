From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 19:12:58 +0000
Message-ID: <207547.c1364573443@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364573443
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work either
```
    system.nssModules = [ pkgs.tcb.out ];
    system.nssDatabases.shadow = lib.mkForce [ "tcb" ];
```

```
...
setting up /etc...
reloading user units for root...
su: Insufficient credentials to access authentication data
...
```
After that, it is not possible to log in.
