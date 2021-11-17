From: "Jauchi" <Jauchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/zabbix-agent: Added an option to specify UserParameters
Date: Wed, 17 Nov 2021 15:08:36 +0000
Message-ID: <146291.c971671449@nixpkgs.nixlore.dev>
In-Reply-To: <146291@nixpkgs.nixlore.dev>
References: <146291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146291#issuecomment-971671449
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @Jauchi wave Thanks for choosing to contribute to nixpkgs!
> 
> Currently I would use the `zabbixAgent` module to write your configuration like this:
> 
> ```nix
> services.zabbixAgent.settings.UserParameter = [
>   "zfs.zpool.health[*],zpool list -H -o health $1"
>   "zfs.get.fsinfo[*],zfs get -o value -Hp $2 $1"
>   ''zfs.get.compressratio[*],zfs get -o value -Hp compressratio $1 | sed "s/x//"''
> ];
> ```
> 
> This avoids any incompatibilities between options and allows you to merge configurations. You can specify `services.zabbixAgent.settings.UserParameter` multiple times and it will include all of your scripts. How does this look to you? Does it solve your problem?

Perfect, so much nicer than the hack I wrote, and it is already supported.
Thank you very much, the pull request can ignored completely!
Would it be possible to add something like this as an example for `services.zabbixAgent.settings`?
