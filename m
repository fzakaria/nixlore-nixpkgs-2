From: "auspham" <auspham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server Docker resources missing execute permission
Date: Sat, 12 Apr 2025 11:36:34 +0000
Message-ID: <252569.c2798796584@nixpkgs.nixlore.dev>
In-Reply-To: <252569@nixpkgs.nixlore.dev>
References: <252569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252569#issuecomment-2798796584
X-GitHub-Login: auspham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to fix by adding pkgs.docker to path

```
systemd.services.gns3-server.path = [pkgs.docker]
```

not the most elegant way but works so far.
