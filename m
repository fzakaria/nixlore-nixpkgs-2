From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Sat, 19 Sep 2020 18:46:36 +0000
Message-ID: <98050.c695343431@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-695343431
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that resolve comes before mdns_minimal in the generated nsswitch.conf:
> ```
> hosts:     files mymachines resolve [!UNAVAIL=return] mdns_minimal [NOTFOUND=return] dns mdns myhostname
> ```
> While archwiki recommended putting mdns_minimal before resolve: wiki.archlinux.org/index.php/Avahi#Hostname_resolution . Not sure if this is the cause.

IIRC I experienced issues with `.local` name resolving a while ago with a certain printer on a certain network. I can't say I can reproduce the issue reliably though, unfortunately.

@flokli seems to have taken special care in https://github.com/NixOS/nixpkgs/commit/fd21793de61bacf8893d7c5f6e7fdd3c76855dfe to put the `mdns` word after the `dns` word - opposite to what the Arch Wiki recommends:

https://github.com/NixOS/nixpkgs/blob/3d36d46fa4b6f97d7c953ee26a84e676b4d9d4d6/nixos/modules/services/networking/avahi-daemon.nix#L241-L244

I couldn't find any mention in [upstream's docs](https://www.mankier.com/5/nsswitch.conf) to what the arch WiKi says.
