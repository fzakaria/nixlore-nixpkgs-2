From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Tue, 20 Jun 2023 23:37:02 +0000
Message-ID: <216003.rc1236007126@nixpkgs.nixlore.dev>
In-Reply-To: <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.patch.22c78c53de3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1236007126
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30365,6 +30365,8 @@ with pkgs;
>  
>    icesl = callPackage ../applications/misc/icesl { };
>  
> +  input-leap = libsForQt5.callPackage ../applications/misc/input-leap {};

```suggestion
  input-leap = libsForQt5.callPackage ../applications/misc/input-leap {
    avahi = avahi.override { withLibdnssdCompat = true; };
  };
```
