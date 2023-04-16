From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Sun, 16 Apr 2023 22:08:55 +0000
Message-ID: <226365.c1510501450@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-1510501450
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after much searching and testing I found it comes from non default network settings.

- Can't be sure if its to do with `MulticastDNS = "yes";`
- Or firewall:
```
firewall.allowedUDPPorts = [
      53 # DNS
      5353 # Multicast
    ];
```
- Or DNS, its always DNS somewhere in the pipeline anyways:
```
# Setup DNS.
services.resolved = {
  enable = true;
};
```
