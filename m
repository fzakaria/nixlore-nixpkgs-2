From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 13 Jan 2022 20:49:31 +0000
Message-ID: <154928.c1012504385@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1012504385
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it may be helpful to just fix nscd.service instead:
```
$ systemctl show nscd | grep WantedBy
WantedBy=nss-user-lookup.target nss-lookup.target

$ systemctl show nss-lookup.target | grep By
$ systemctl show nss-user-lookup.target | grep By
```

Of course stc will not start nscd if nobody wants the service…
