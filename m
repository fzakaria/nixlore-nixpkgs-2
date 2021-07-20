From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Tue, 20 Jul 2021 17:52:38 +0000
Message-ID: <128032.c883581909@nixpkgs.nixlore.dev>
In-Reply-To: <128032@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#issuecomment-883581909
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this works but i had to apply both commits to my local checkout of nixpkgs and rebuild from that 
[`a3c5f0c` (#128032)](https://github.com/NixOS/nixpkgs/pull/128032/commits/a3c5f0cba8fa9c4d9782ef83757be6e4028f54b7)

```
/swapfile none swap nofail,noatime,pri=0,discard=once
```

if `..."options" = [ "" "noatime" ];...` then the output of rebuild is 
```
error: A definition for option `swapDevices.[definition 1-entry 1].options.[definition 1-entry 1]' is not of type `non-empty string'. Definition values:
- In `/etc/nixos/nixos/wmconf.nix': ""
```
