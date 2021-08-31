From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tasks/network-interfaces: Assign mac to new wlan interface instead of underlying one
Date: Tue, 31 Aug 2021 15:59:26 +0000
Message-ID: <135315.rc699466455@nixpkgs.nixlore.dev>
In-Reply-To: <135315.patch.8d3527aa887e@nixpkgs.nixlore.dev>
References: <135315@nixpkgs.nixlore.dev> <135315.patch.8d3527aa887e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135315#discussion_r699466455
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -721,6 +721,24 @@ let
> [...]
> +          wlan0 = { device = "wlan0"; };
> +          wap0 = { device = "wlan0"; mac = testMac; };
> +        };
> +      };
> +      testScript = ''
> +        machine.start()
> +        machine.wait_for_unit("network.target")
> +        machine.succeed("ip address show wap0 | grep ${testMac}")

```suggestion
        machine.wait_until_succeeds("ip address show wap0 | grep -q ${testMac}")
```

This is the only way I've found to make the test realiably pass. Otherwise it may run the command before the interface is fully set up.
