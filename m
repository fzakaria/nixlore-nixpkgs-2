From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: init at 2.3.3
Date: Mon, 28 Aug 2023 15:47:17 +0000
Message-ID: <239028.c1695929319@nixpkgs.nixlore.dev>
In-Reply-To: <239028@nixpkgs.nixlore.dev>
References: <239028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239028#issuecomment-1695929319
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, in reality issues would arise in conjunction with stuff like `filterForward`

I was actually wrong here, as NixOS' nftables firewall already does the correct thing and allows forwarding for anything DNAT'ed

https://github.com/NixOS/nixpkgs/blob/d1d57f39aa1f41d6c45ec256a81ee3a8f05acb7e/nixos/modules/services/networking/firewall-nftables.nix#L164

---

Now that #207758 has merged, it should be perfectly viable to declare miniupnpd's tables declaratively and avoid the scripts altogether:

```nix
{
  # This is essentially a no-op table - we don't need this because
  # NixOS will allow forwarding anything DNATed by default.
  # Omitting the forward chain and its "drop" policy here avoids
  # two forward chains (miniupnpd and nixos-fw) stepping on each others toes.
  networking.nftables.tables.miniupnpd = {
    family = "inet";
    content = ''
      chain miniupnpd {}
    '';
  };

  networking.nftables.tables.miniupnpd-nat = {
    family = "inet";
    content = ''
      chain prerouting_miniupnpd {
        type nat hook prerouting priority dstnat;
      }
      chain postrouting_miniupnpd {
        type nat hook postrouting priority srcnat;
      }
    '';
  };
}
```
