From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Sun, 23 Nov 2025 22:33:26 +0000
Message-ID: <94011.c3568412027@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3568412027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using DHCP and my DHCP server is sending the domain-name option (that mismatches `config.networking.domain`). The DHCP client in my case is whatever Networkmanager uses. Can you point out what is wrong now?

```
nix-repl> nixosConfigurations.gaia.config.networking.hostName
"gaia"

nix-repl> nixosConfigurations.gaia.config.networking.domain  
"lossy.network"
```

```
❯ hostname 
gaia
❯ hostname -f
gaia.lossy.network
```

```
❯ cat /etc/hosts
127.0.0.1 localhost
::1 localhost
127.0.0.2 gaia.lossy.network gaia
```

```
> grep hosts /etc/nsswitch.conf
hosts:     mymachines resolve [!UNAVAIL=return] files myhostname dns
```
