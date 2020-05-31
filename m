From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Sun, 31 May 2020 18:32:02 +0000
Message-ID: <89171.rc432972196@nixpkgs.nixlore.dev>
In-Reply-To: <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r432972196
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11065,6 +11065,8 @@ in
>  
>    uhd = callPackage ../applications/radio/uhd { };
>  
> +  uhhyou.lv2 = callPackage ../applications/audio/uhhyou.lv2 { };

That's a terrible name for an attribute at `top-level/all-packages.nix`. How about `LV2Plugins`? I noticed there are other lv2 plugins derivations (I don't know what that is) with similar names. Perhaps you should build yourselves a mini "ecosystem" of `lv2Plugins` or `lv2.pkgs` attribute set, where they can be composed together like Python... However, that's out of scope for this PR so perhaps this name is not too bad.
