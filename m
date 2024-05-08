From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Wed, 08 May 2024 16:54:44 +0000
Message-ID: <226365.c2101009975@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-2101009975
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue, but needed to also enable port 5353 for multicast traffic for things to work.
I was trying to run immich, and the service was not able to connect until I had done so.

```
networking.firewall.interfaces."podman+".allowedUDPPorts = [53 5353];
```
