From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub - add ipv6 support
Date: Sat, 19 Mar 2022 09:37:56 +0000
Message-ID: <164713.c1072977559@nixpkgs.nixlore.dev>
In-Reply-To: <164713@nixpkgs.nixlore.dev>
References: <164713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164713#issuecomment-1072977559
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My corrected and testes hotfix:
```
#workaround for adding missung ipv6 AF, 
systemd.services.seahub.serviceConfig.RestrictAddressFamilies = [ "AF_INET6" ]; 
```

generates this systemd service file, as it looks like the arguments get merged:
```
....
RestrictAddressFamilies=AF_UNIX
RestrictAddressFamilies=AF_INET
RestrictAddressFamilies=AF_INET6
....
```

Patch should be still fine :)
