From: "airblag" <airblag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jitsi-meet / jicofo uses old config file sip-communicator.properties (breaks secure domain auth)
Date: Thu, 14 Oct 2021 14:43:33 +0000
Message-ID: <141641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141641
X-GitHub-Login: airblag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nix module file for jitsi-meet is generating a config file /etc/jitsi/jicofo/sip-communicator.properties 
https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/services/networking/jicofo.nix#L79

This seem to be deprecated upstream (I can't find a link explaining the change, but a lot of stuff refers to the "new config"). The new example file is  https://github.com/jitsi/jicofo/blob/master/src/main/resources/reference.conf

For debian, they migrated the old config to the new one in the postinst script :
https://github.com/jitsi/jicofo/blob/master/debian/postinst

In my setup (still running videobridge 2.1-416) I use the "secure domain" to ask for authentication before creating a room. When updating to 2.1-551 I had the same bug as described here :

https://github.com/jitsi/docker-jitsi-meet/issues/1018#issuecomment-821553436

This can be fixed by setting in jicofo.conf 
```
xmpp { 
 [...]
  client { 
    [...]
    client-proxy = focus.example.com
  }
}
```

I can not find out how to make it work in nixos, since I can't find a corresponding key for sip-communicator.properties (and I'm a nixOS newbie :).

I guess it would be necessary to rework the nix module to create the "new" config files, but I'm also happy with any workaround

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141641
