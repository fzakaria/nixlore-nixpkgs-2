From: "peter-romfeld-bcw" <peter-romfeld-bcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Tue, 06 Aug 2024 11:25:27 +0000
Message-ID: <218813.c2271058992@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-2271058992
X-GitHub-Login: peter-romfeld-bcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah i tried a overlay with the older nsncd and co versions
```
  nixpkgs.overlays = [
    (self: super: {
      nsncd = pkgs-22-11.nsncd;
      google-guest-oslogin = pkgs-22-11.google-guest-oslogin;
      google-guest-configs = pkgs-22-11.google-guest-configs;
      google-guest-agent = pkgs-22-11.google-guest-agent;
    })
  ];
```

but i still got the error (like you said something else is bringing nsncd down), for now i just use this (seems working so far):
```
services.nscd.enableNsncd = false;
```
