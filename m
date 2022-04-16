From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sat, 16 Apr 2022 22:02:05 +0000
Message-ID: <153072.rc851675568@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r851675568
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,310 @@
> [...]
> +    };
> +
> +    users.groups = {
> +      "nx" = {};
> +    };
> +
> +    services.nxserver = {
> +      serverSettings = {

I get a bunch of firewall errors in the logs where it's trying to make changes to `iptables`, which fails. 

```
104940 104940 2022-04-16 14:46:25 770.929 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwget.sh ip6tables INPUT' with pid '104991/104991' finished with exit code 1 after 0,010 seconds.
104940 104940 2022-04-16 14:46:25 771.166 NXSERVER WARNING! Cannot check ip6tables status. Exit value '1'. Please check the 'nxerror.log' file for possible issues.                                                    104940 104940 2022-04-16 14:46:25 783.256 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwget.sh iptables INPUT' with pid '104994/104994' finished with exit code 1 after 0,011 seconds.
104940 104940 2022-04-16 14:46:25 783.429 NXSERVER WARNING! Cannot check iptables status. Exit value '1'. Please check the 'nxerror.log' file for possible issues.                                                     104940 104940 2022-04-16 14:46:25 795.454 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwadd.sh iptables 4000 tcp 1' with pid '104997/104997' finished with exit code 1 after 0,010 seconds.
104940 104940 2022-04-16 14:46:25 795.633 NXSERVER WARNING! Cannot add firewall rule for '4000' with 'iptables' command. Exit value '1'. Please check the nxerror.log file for possible issues.
104940 104940 2022-04-16 14:46:25 807.477 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwadd.sh ip6tables 4000 tcp 1' with pid '105000/105000' finished with exit code 1 after 0,010 seconds.
104940 104940 2022-04-16 14:46:25 807.650 NXSERVER WARNING! Cannot add firewall rule for '4000' with 'ip6tables' command. Exit value '1'. Please check the nxerror.log file for possible issues.
104940 104940 2022-04-16 14:46:25 819.608 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwadd.sh iptables 5353 udp 1' with pid '105003/105003' finished with exit code 1 after 0,010 seconds.
104940 104940 2022-04-16 14:46:25 819.783 NXSERVER WARNING! Cannot add firewall rule for '5353' with 'iptables' command. Exit value '1'. Please check the nxerror.log file for possible issues.
104940 104940 2022-04-16 14:46:25 831.840 NXSERVER WARNING! Process '/nix/store/1vm2kik66jxjdmr5li9avyj64k5c7r0g-nomachine-7.9.2/NX/bin/nxexec nxfwadd.sh ip6tables 5353 udp 1' with pid '105006/105006' finished with exit code 1 after 0,010 seconds.
104940 104940 2022-04-16 14:46:25 832.075 NXSERVER WARNING! Cannot add firewall rule for '5353' with 'ip6tables' command. Exit value '1'. Please check the nxerror.log file for possible issues.
```

Guessing we should add `EnableFirewallConfiguration = false;`.
