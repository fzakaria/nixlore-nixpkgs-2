From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Mon, 26 Oct 2020 19:40:31 +0000
Message-ID: <101369.c716779179@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-716779179
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

Regarding sddm issue.

It is decalred in `all-packages.nix` as
```
sddm = libsForQt514.callPackage ../applications/display-managers/sddm { };
```
If I change its declaration to 
```
sddm = libsForQt5.callPackage ../applications/display-managers/sddm { };
```
and rebuild then issue is not present and sddm starts without errors. But I'm not sure if this is correct solution or not.
