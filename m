From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awesome: add wrapped awesome to systemPackages
Date: Tue, 01 Sep 2020 10:59:33 +0000
Message-ID: <95750.rc481053388@nixpkgs.nixlore.dev>
In-Reply-To: <95750.patch.a05a815e0722@nixpkgs.nixlore.dev>
References: <95750@nixpkgs.nixlore.dev> <95750.patch.a05a815e0722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95750#discussion_r481053388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
> @@ -11,6 +11,9 @@ let
>      " --search " + (getLuaPath path "share") +
>      " --search " + (getLuaPath path "lib")
>    );
> +  awesomeWrapped = (writeScriptBin ".awesome-wrapped" ''


Normally with `wrapProgram` the wrapper becomes available under the normal name and the original executable is moved to `.$exeName-wrapped` - the opposite of what you're doing here.

I don't see a reason to keep the non-wrapped `awesome` around, so to avoid confusion I think it makes sense to use plain `awesome` as the name for the wrapper and remove the original `awesome` from `systemPackages`.

If there's a good reason to keep the original around, you could use a name like `awesome-wrapped` or something similar.
