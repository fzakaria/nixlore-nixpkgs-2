From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Sun, 11 May 2025 19:27:22 +0000
Message-ID: <220616.c2870061767@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#issuecomment-2870061767
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I included this PR on my configuration and enabled the new service. The CLI works without errors and a VPN connection appears on the network toolbar, but nothing can reach the internet while the VPN is on.
>
> https://asciinema.org/a/622115
>
> Some logs that pop to my eye looking at `journalctl` (many of them appear dozens of times, deduplicated here):
>
> ```
> Nov 20 22:08:45 lotus-notebook NetworkManager[1157]: <warn>  [1700528925.3594] platform-linux: do-add-ip6-address[3: fe80::593c:2422:ac99:5603]: failure 13 (Permission denied)Nov 20 22:08:45 lotus-notebook NetworkManager[1157]: <warn>  [1700528925.3596] platform-linux: do-add-ip6-address[3: 2804:431:cff4:4013:27e:c0b7:3e3f:d5fc]: failure 13 (Permission denied)
> Nov 20 22:08:55 lotus-notebook NetworkManager[1157]: <warn>  [1700528935.3704] ipv6ll[ed26c579b7c34ba4,ifindex=3]: changed: no IPv6 link local address to retry after Duplicate Address Detection failures (back off)
> Nov 20 22:08:43 lotus-notebook NetworkManager[1157]: <warn>  [1700528923.3581] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast 2804:431:cff4:4013::/64 dev 3 metric 600 mss 0 rt-src ndisc
> Nov 20 22:08:43 lotus-notebook NetworkManager[1157]: <warn>  [1700528923.3582] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast fe80::/64 dev 3 metric 1024 mss 0 rt-src ipv6ll
> Nov 20 22:08:43 lotus-notebook NetworkManager[1157]: <warn>  [1700528923.3582] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast 2804:431:cff4:4013::/64 via fe80::1272:23ff:fe4d:8f9d dev 3 metric 605 mss 0 rt-src ndisc pref high
> Nov 20 22:08:43 lotus-notebook NetworkManager[1157]: <warn>  [1700528923.3582] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast ::/0 via fe80::1272:23ff:fe4d:8f9d dev 3 metric 600 mss 0 rt-src ndisc pref high
> Nov 20 22:08:55 lotus-notebook NetworkManager[1157]: <warn>  [1700528935.3714] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast fe80::1272:23ff:fe4d:8f9d/128 dev 3 metric 605 mss 0 rt-src ndisc pref high
> Nov 20 22:09:05 lotus-notebook NetworkManager[1157]: <warn>  [1700528945.3737] l3cfg[c32dba33dea40a41,ifindex=3]: unable to configure IPv6 route: type unicast fe80::/64 dev 3 metric 1024 mss 0 rt-src ipv6ll
> ```
>
> Nothing fancy in my attempt, just wired in this PR: [Fryuni/config-files@fe89e16](https://github.com/Fryuni/config-files/commit/fe89e161a48b34c6218350830d139777aeb00fe4)
>
> I tried disabling my encrypted DNS in case that was conflicting but had no luck, still doesn't work.

I usually need to `networking.firewall.enable = false;`
