From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall reload on NixOS upgrade kills networking
Date: Sun, 20 Nov 2022 17:49:35 +0000
Message-ID: <201614.c1321199953@nixpkgs.nixlore.dev>
In-Reply-To: <201614@nixpkgs.nixlore.dev>
References: <201614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201614#issuecomment-1321199953
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, had a look at the generated `nft` tables, and found a funny little inconsistency when `iptables -L` gets stuck:

```
chain FORWARD {
    type filter hook forward priority filter; policy drop;
     counter packets 1961 bytes 278235 jump CNI-FORWARD
    counter packets 910 bytes 66864 jump nixos-fw
}
```

Wonder if this has something to do with it? Looks like a conflict between Podman's firewall settings and my own "funnel `FORWARD` into the NixOS-generated firewall".

Maybe Podman uses `nft` directly and `iptables-nft` then walks in and breaks the chain?
