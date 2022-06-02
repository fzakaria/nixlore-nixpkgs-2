From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Thu, 02 Jun 2022 08:22:25 +0000
Message-ID: <175624.c1144586654@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1144586654
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was suggesting adding bindReadOnlyPaths/readOnlyPaths to the dhcpd module

Sorry, I'm still not sure what you're proposing. Do you mean adding a covenience option like `services.dhcpd6.readOnlyPaths` that maps to `systemd.services.dhcpd6.bindReadOnlyPaths` or something like
```
// optionalAttrs (config.services.bind.enable)
  {
    services.systemd.dhcpd6.bindReadOnlyPaths = [ "/etc/bind/rndc.key" ];
  }
```
to the dhcpd module?

At any rate, it's probably easier to review a PR than discussing this here.
