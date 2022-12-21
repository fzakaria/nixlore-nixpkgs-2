From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 21 Dec 2022 18:36:37 +0000
Message-ID: <207058.c1361854002@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1361854002
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS cannot automatically track changes in the ruleset file.
It's best to write rules in a nix file. Example:
```
  networking = {
    nftables.ruleset = ''
      table inet filter {
        chain INPUT {
          type filter hook input priority filter; policy drop;
...
        }
        chain OUTPUT {
          type filter hook output priority filter; policy accept;
        }
        chain FORWARD {
          type filter hook forward priority filter; policy drop;
        }
      }
    '';
  };

```
