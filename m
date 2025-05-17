From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS cannot print to network printer due to mdns timeouts
Date: Sat, 17 May 2025 22:07:06 +0000
Message-ID: <118628.c2888604306@nixpkgs.nixlore.dev>
In-Reply-To: <118628@nixpkgs.nixlore.dev>
References: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-2888604306
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had this exact same issue, so will respond to the questions above.

> What is your value of services.avahi.nssmdns6?

`services.avahi.nssmdns6` - default (false)
`services.avahi.ipv6` - default  (false)

To be precise my config is:

```nix
  services.avahi = {
    enable = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true;
    };

    # see https://nixos.wiki/wiki/Printing
    # see https://github.com/NixOS/nixpkgs/issues/118628
    nssmdns4 = true;
  };
```

> What's the output of grep hosts /etc/nsswitch.conf?

```
passwd:    files systemd
group:     files [success=merge] systemd
shadow:    files
sudoers:   files

hosts:     mymachines mdns4_minimal [NOTFOUND=return] resolve [!UNAVAIL=return] files myhostname dns mdns4
networks:  files

ethers:    files
services:  files
protocols: files
rpc:       files
```

> Does it help to set services.avahi.nssmdns6 or services.avahi.ipv6 to false?

I believe that is the case already.

In the past I used the hack described in https://github.com/NixOS/nixpkgs/issues/118628#issuecomment-2887981362 but it looks like I got something very similar anyway, possibly because I am setting `nssmdns4`.
