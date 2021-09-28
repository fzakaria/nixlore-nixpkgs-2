From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 28 Sep 2021 23:43:02 +0000
Message-ID: <97362.c929702229@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-929702229
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is going to happen, maybe we should consider moving the wakeonlan option under interface, so e.g. 
```nix
networking.interfaces.enp8s0.wol = {
  enable = true;
  # if set to anything then it's assumed as the prefered method
  password = "";
  # mac address only needed if networking.interfaces.name.macAdress is not set
  macAdress = "bla bla";
}
```
would by my preferred way of configuring it
