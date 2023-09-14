From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: default firewallBackend to nftables, remove firewallBackend
Date: Thu, 14 Sep 2023 14:21:07 +0000
Message-ID: <240918.c1719551556@nixpkgs.nixlore.dev>
In-Reply-To: <240918@nixpkgs.nixlore.dev>
References: <240918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240918#issuecomment-1719551556
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

automatic detection simply checks if the nft executable exists and then uses nft right away, which i assume will always be the case in nixos since we patch the path in

meaning the effective default is nftables.

will it be more or less confusing if we set this explicitly?
can legacy iptables even still be enabled? otherwise we might want to get rid of the firewallBackend

````
static NMFirewallBackend
_firewall_backend_detect(void)
{
    if (g_file_test(NFT_PATH, G_FILE_TEST_IS_EXECUTABLE))
        return NM_FIREWALL_BACKEND_NFTABLES;
    if (g_file_test(IPTABLES_PATH, G_FILE_TEST_IS_EXECUTABLE))
        return NM_FIREWALL_BACKEND_IPTABLES;

    return NM_FIREWALL_BACKEND_NFTABLES;
}
```
