From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualboxGuestAdditions: xserverABI
Date: Tue, 19 Apr 2022 12:16:46 +0000
Message-ID: <169177.rc852988235@nixpkgs.nixlore.dev>
In-Reply-To: <169177.rc852980401@nixpkgs.nixlore.dev>
References: <169177@nixpkgs.nixlore.dev> <169177.rc852980401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169177#discussion_r852988235
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
> @@ -11,7 +11,7 @@ let
>    # (not via videoDrivers = ["vboxvideo"]).
>    # It's likely to work again in some future update.
>    xserverABI = let abi = xserverVListFunc 0 + xserverVListFunc 1;
> -    in if abi == "119" || abi == "120" then "118" else abi;
> +    in if abi == "119" || abi == "120" || abi == "211" then "118" else abi;

Actually we might drop it.  Nothing but >= 1.18 is in use for quite some time, and it doesn't seem like it will change soon.  (meaning I see nothing newer on virtualbox side etiher)
