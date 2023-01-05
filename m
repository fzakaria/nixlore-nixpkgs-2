From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting `services.tailscale.useRoutingFeatures = "server"` usually doesn't work
Date: Thu, 05 Jan 2023 00:35:22 +0000
Message-ID: <209119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209119
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `services.tailscale.useRoutingFeatures = "server"` causes an error on systems where the `proxyARP` option is off for all interfaces, which is the default case. This is because the tailscale option [is implemented](https://github.com/NixOS/nixpkgs/blob/677ed08a50931e38382dbef01cba08a8f7eac8f6/nixos/modules/services/networking/tailscale.nix#L85) as:

```nix
    boot.kernel.sysctl = mkIf (cfg.useRoutingFeatures == "server" || cfg.useRoutingFeatures == "both") {
      "net.ipv4.conf.all.forwarding" = mkDefault true;
      "net.ipv6.conf.all.forwarding" = mkDefault true;
    };
```

But [network-interfaces.nix:1374](https://github.com/NixOS/nixpkgs/blob/8ba56d7c0d7490680f2d51ba46a141eca7c46afa/nixos/modules/tasks/network-interfaces.nix#L1374) sets a conflicting default:
```nix
"net.ipv4.conf.all.forwarding" = mkDefault (any (i: i.proxyARP) interfaces);
```

The use of `mkDefault` for the tailscale option was requested by @RaitoBezarius [in the original PR](https://github.com/NixOS/nixpkgs/pull/201119#discussion_r1037123185) from @Enzime, but I'm not sure that this makes sense. First of all, if you want to enable "server routing features", then enabling IP forwarding is a requirement, not a default. If I set `useRoutingFeatures = "server"` and something else sets ip forwarding to false, that's when I'd want to see an error, rather than the issue being silently ignored. Secondly, I don't understand the original comment's claim that "it would prevent fine-grained `net.ipv4.conf.$interface.forwarding = true`". I don't know how the kernel handles the per-interface setting being different than the "all" setting, but it seems moot; we're talking here about defaults in the NixOS module system, not in sysctl.

So, I think the `mkDefault`s should be removed in the above code from tailscale.nix.

### Steps To Reproduce
1. Set `services.tailscale.useRoutingFeatures = "server"` on a system where the `proxyARP` option is off for all interfaces (which is the default).
2. Receive this error when building the system closure:
```
error: The option `boot.kernel.sysctl."net.ipv4.conf.all.forwarding"' is defined multiple times.

       Definition values:
       - In `/nix/store/wh4nnz2ga9lpxl406ia1cnsi891xaa4x-source/nixos/modules/services/networking/tailscale.nix': true
       - In `/nix/store/wh4nnz2ga9lpxl406ia1cnsi891xaa4x-source/nixos/modules/tasks/network-interfaces.nix': false
```

### Notify maintainers
I feel like it probably isn't necessary to page more maintainers right away? Let's start with the above; someone will know if we need more eyes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209119
