From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD is not using nftables
Date: Fri, 11 Mar 2022 14:38:47 +0000
Message-ID: <163565.c1065173100@nixpkgs.nixlore.dev>
In-Reply-To: <163565@nixpkgs.nixlore.dev>
References: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565#issuecomment-1065173100
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the DHCP issue, there is a conflict between the INPUT chain in the filter table and the lxd table created by LXD.
When `networking.firewall.enable` is true, packets are dropped by the nixos-fw chain. So all the input accept rules on the bridges set by LXD are useless.

> https://gist.github.com/Patryk27/32c1a210a98f6f873ff9d1a25fa41043 (`nix-build nixos/tests/lxd-network.nix` gets stuck on the DHCP)

In your test `networking.firewall.enable` is disabled in the LXD container but not in the test system so there is still the nixos-fw dropping the DHCP requests.
It should works if you add :
```diff
--- a/nixos/tests/lxd-network.nix
+++ b/nixos/tests/lxd-network.nix
@@ -57,6 +57,11 @@ in {
       diskSize = 2048;
       lxd.enable = true;
     };
+
+    networking = {
+      firewall.enable = false;
+      nftables.enable = true;
+    };
   };
 
   testScript = ''
```

So, fixing the ntfables issue in will break LXD for anyone using `networking.firwall.enable` :-| . The bridges interfaces must be manually added to `networking.firewall.trustedInterfaces` .

There is an interesting discussion here about the same DHCP issue with ufw  : https://discuss.linuxcontainers.org/t/lxd-bridge-doesnt-work-with-ipv4-and-ufw-with-nftables/10034
