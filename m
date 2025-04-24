From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Thu, 24 Apr 2025 06:05:57 +0000
Message-ID: <121694.c2826482555@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2826482555
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> `/etc/apparmor.d/nix-firefox` for example:
>
> ```
> abi <abi/4.0>,
> 
> include <tunables/global>
> 
> profile nix-firefox /nix/store/*-firefox-*/**/* flags=(default_allow) {
>   userns,
> }
> ```
This worked for me for chromium, making sure to run the `sudo apparmor_parser -r /etc/apparmor.d/...` command for  the created file  after saving it.
