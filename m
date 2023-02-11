From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: add IPv6rs option
Date: Sat, 11 Feb 2023 19:56:04 +0000
Message-ID: <215493.c1426864557@nixpkgs.nixlore.dev>
In-Reply-To: <215493@nixpkgs.nixlore.dev>
References: <215493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215493#issuecomment-1426864557
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        interface enp1s0
                #ipv6rs
                ia_na 1
                ia_pd 1 br0/0



noipv6rs
```
The recipe is generating a configuration that looks like this. I am not sure how dhcpcd precedence works. However, moving the two `noipv6rs` lines above `${cfg.extraConfig}` seems to do the right thing for my system now. This also lets `${cfg.extraConfig}` override the setting which makes sense to me. Does moving it back up break anything with your configuration/tests?
