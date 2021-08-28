From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs: increase UDP buffer size
Date: Sat, 28 Aug 2021 09:28:30 +0000
Message-ID: <135850.c907600197@nixpkgs.nixlore.dev>
In-Reply-To: <135850@nixpkgs.nixlore.dev>
References: <135850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135850#issuecomment-907600197
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a similar patch a while ago: https://github.com/Luflosi/nixpkgs/commit/753370978743a6c17c66b9e33d02f5c13b81e21f. It adds an option to turn this off, not sure how useful that is though. But I didn't yet try to upstream it because I still needed to write a changeling entry and there is a different more general problem. When one enables at least two of the following services, transmission, IPFS and jitsi-videobridge, they will set `net.core.rmem_max` to different values and one of them wins (not clearly defined which one).
transmission:
```
"net.core.rmem_max" = mkDefault "4194304"; # 4MB
```
IPFS:
```
"net.core.rmem_max" = mkDefault 2500000;
```
jitsi-videobridge:
```
"net.core.rmem_max" = mkDefault 10485760;
```
I would expect the highest value to win but this is not what happens. Unfortunately I have no idea how to fix this.
