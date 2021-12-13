From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ip vrf exec fails with BPF error
Date: Mon, 13 Dec 2021 21:33:30 +0000
Message-ID: <145673.c992930602@nixpkgs.nixlore.dev>
In-Reply-To: <145673@nixpkgs.nixlore.dev>
References: <145673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145673#issuecomment-992930602
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you need a higher memlock for `ip vrf exec`?
I have

``` nix
{
  security.pam.loginLimits = [
    { domain = "*"; item = "memlock"; type = "-"; value = 8192; }
  ];
}
```
