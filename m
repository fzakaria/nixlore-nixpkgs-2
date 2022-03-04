From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE hangs when using brscan5 backend with certain scanners
Date: Fri, 04 Mar 2022 13:25:32 +0000
Message-ID: <162304.c1059160395@nixpkgs.nixlore.dev>
In-Reply-To: <162304@nixpkgs.nixlore.dev>
References: <162304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162304#issuecomment-1059160395
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch wiki has an [entry](https://wiki.archlinux.org/title/SANE#Firewall) about firewall-related stuff causing hanging that sounds similar. I know you said you tried by disabling the firewall and such, but it might be illuminating to see what's happening on the wire.

Could you try to do a packet capture of the sane traffic? I think something like this should work:
`sudo tcpdump -i lo port 6566 -w saned.pcap`

Additionally, can you enable debug logging for the sane daemon? 
```nix
  systemd.services."saned@" = {
      environment = {
        SANE_DEBUG_DLL="128"; SANE_DEBUG_BROTHER5="128"; SANE_DEBUG_NET="128";
      };
  };
```
I think that should get us some more detailed logs from the sane daemon.
