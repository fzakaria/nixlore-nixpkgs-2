From: "2b" <2b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iptables: crashes on nft conntrack rules: "double free detected"
Date: Fri, 01 Jul 2022 15:29:01 +0000
Message-ID: <175684.c1172464978@nixpkgs.nixlore.dev>
In-Reply-To: <175684@nixpkgs.nixlore.dev>
References: <175684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175684#issuecomment-1172464978
X-GitHub-Login: 2b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Seems like opensnitch adds nft mangle rules which iptables is unable to read:

```console
# nft list ruleset

...
table ip mangle {
        chain output {
                type route hook output priority mangle; policy accept;
                ct state related,new queue flags bypass to 0
        }
}
table ip6 mangle {
        chain output {
                type route hook output priority mangle; policy accept;
                ct state related,new queue flags bypass to 0
        }
}
```

Workaround: apply an [upstream patch](https://git.netfilter.org/iptables/commit/?id=4318961230bce82958df82b57f1796143bf2f421), so iptables would correctly handle such issues:

```nix
environment.systemPackages = with pkgs; [
  (iptables.overrideAttrs (oldAttrs: rec {
   patches = [
      (fetchpatch {
        url = "https://git.netfilter.org/iptables/patch/?id=4318961230bce82958df82b57f1796143bf2f421";
        sha256 = "KoIqADj4fam4li959NxLOZjlkL+3XfSatfH4U6T/HLk=";
      })
    ];
  }))
];
```

After the patch:

```console
# iptables -L -t mangle

iptables v1.8.7 (nf_tables): table `mangle' is incompatible, use 'nft' tool.
```

Iptables invocation on the rest tables works as expected.
