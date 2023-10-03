From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Tue, 03 Oct 2023 16:09:58 +0000
Message-ID: <162871.c1745295728@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#issuecomment-1745295728
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your help !
I just added your configuration and I can do `nixos-rebuild switch`.
From gnome settings or from http://localhost:63, I can add the brother printer with your driver !
But I can't print anything. The print task return `"Unable to locate printer "BRN00809276F8F3.local"."`
In cups, I see this path : `dnssd://Brother%20DCP-J315W._pdl-datastream._tcp.local/`

I searched for help, added [nssmdns](https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=nssmdns) to environment.systemPackages
and added 
```
services.avahi.enable = true;
services.avahi.nssmdns = true;
```
But always same error :/
Any idea ?
