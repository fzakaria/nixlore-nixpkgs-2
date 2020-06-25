From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.5 -> 0.5.6, fix dialouge crashing bug
Date: Thu, 25 Jun 2020 14:40:11 +0000
Message-ID: <91466.rc445610146@nixpkgs.nixlore.dev>
In-Reply-To: <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
References: <91466@nixpkgs.nixlore.dev> <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91466#discussion_r445610146
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -25,34 +58,51 @@ let
> [...]
> +  propagatedBuildInputs = [
> +    evdev distro pyyaml pygobject3 requests pillow dbus-python
>    ];
>  
> -  propagatedBuildInputs = [
> -    evdev pyyaml pygobject3 requests pillow dbus-python
> +  # avoid double wrapping
> +  dontWrapGApps = true;

Also good gatch
