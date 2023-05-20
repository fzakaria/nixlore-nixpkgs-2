From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall reload on NixOS upgrade kills networking
Date: Sat, 20 May 2023 00:02:41 +0000
Message-ID: <201614.c1555384144@nixpkgs.nixlore.dev>
In-Reply-To: <201614@nixpkgs.nixlore.dev>
References: <201614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201614#issuecomment-1555384144
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a permanent workaround by systematically flushing the entire firewall on unit stop, ensuring it is regenerated from a clean slate:

```nix
extraStopCommands = ''
  iptables -F
  ip6tables -F
'';
```
