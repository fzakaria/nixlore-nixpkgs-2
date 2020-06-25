From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.5 -> 0.5.6, fix dialouge crashing bug
Date: Thu, 25 Jun 2020 07:49:22 +0000
Message-ID: <91466.rc445370729@nixpkgs.nixlore.dev>
In-Reply-To: <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
References: <91466@nixpkgs.nixlore.dev> <91466.patch.25c970554ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91466#discussion_r445370729
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -25,34 +58,51 @@ let
> [...]
> -    evdev pyyaml pygobject3 requests pillow dbus-python
> +  # avoid double wrapping
> +  dontWrapGApps = true;
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${binPath}"
> +    ''''${gappsWrapperArgs[@]}''
>    ];
> +  # needed for glib-schemas to work correctly (will crash on dialogues otherwise)

Maybe add a link to the issue.
