From: "2brownc" <2brownc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blocky: unexpected behaviour with blacklists and whitelists
Date: Mon, 08 May 2023 14:53:35 +0000
Message-ID: <230698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230698
X-GitHub-Login: 2brownc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[`blocky`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/blocky.nix) is a DNS proxy and ad-blocker for the local network

**I regret the confusion. Please ignore I will close this.**

~~It will take a list of "blacklists" and deny access to the domains in the list.~~

~~But the opposite behavior is observed. Domains on the blacklist are allowed while domains in the whitelist are blocked.~~

### Steps To Reproduce
```
services.blocky = {
  enable = true;
  settings = {
    ports.dns = ["127.0.0.10:53"];
    upstream = {
      default = [
                  "https://security.cloudflare-dns.com/dns-query"
                  "https://dns.google/dns-query"
                  "tcp-tls:dns.quad9.net"
                ];
    };

    blocking = {
      whiteLists = {
        addedToBlackList = [
          "https://gitlab.com/hagezi/mirror/-/raw/main/dns-blocklists/hosts/ultimate.txt"
        ];
      };

      blackLists = {
        addedToWhiteList = [ 
          "https://raw.githubusercontent.com/nextdns/click-tracking-domains/main/domains"
        ];
      };

    
      clientGroupsBlock = {
        default = [ "addedToBlackList" ];
      };
    };

    bootstrapDns = {
      upstream = "tcp-tls:dns.google";
      ips = [ "8.8.4.4"  ]; # google public dns
    };

    hostsFile = {
      filePath = "/etc/hosts";
    };

   log.level = "debug";
  };
};
```
### Expected behavior
~~I expect the domains in the "whitelist" be allowed but they are in fact blocked as if they are in the "blacklist". And ones in the whitelist are denied.~~
```
$ sudo journalctl --unit blocky -r

May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46] DEBUG server: -> caching: disabled
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        TOTAL: 1111071 entries
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        addedToBlackList: 1111071 entries
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:      whitelist cache entries:
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        TOTAL: 467 entries
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        addedToWhiteList: 467 entries
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:      blacklist cache entries:
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:           - https://gitlab.com/hagezi/mirror/-/raw/main/dns-blocklists/hosts/ultimate.txt
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        addedToBlackList:
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:      whitelist:
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:           - https://raw.githubusercontent.com/nextdns/click-tracking-domains/main/domains
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:        addedToWhiteList:
May 08 20:32:46 PC0 blocky[23343]: [2023-05-08 20:32:46]  INFO server:      blacklist:
```
There is a bit of a confusion because using the `-r` switch means the log is displayed in reverse.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@bjornfor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.27, NixOS, 23.05 (Stoat), 23.05pre480849.f73acb57332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - channels(moss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230698
