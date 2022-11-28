From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: reinit at 6.1.0-beta.1
Date: Mon, 28 Nov 2022 00:02:19 +0000
Message-ID: <199592.rc1033035048@nixpkgs.nixlore.dev>
In-Reply-To: <199592.patch.bd35bc1f873a@nixpkgs.nixlore.dev>
References: <199592@nixpkgs.nixlore.dev> <199592.patch.bd35bc1f873a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199592#discussion_r1033035048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,25 +1,67 @@
> [...]
>    # (Alternatively we could try to patch the asar archive, but that requires a
>    # few additional steps and might not be the best idea.)
>  
>    src = fetchurl {
> -    url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_${version}_amd64.deb";
> -    sha256 = "sha256-+zeYjWRFEY09f3o49TcJU14fM1Wks7uR0GsyU2eMJPk=";
> +    url = "https://updates.signal.org/desktop/apt/pool/main/s/${pname}/${pname}_${version}_amd64.deb";
> +    hash = if beta then "sha256-Em3JgFlcQTNefFyJgjvYK/23otijXVcqO+cnL2ahJ5I=" else "sha256-+zeYjWRFEY09f3o49TcJU14fM1Wks7uR0GsyU2eMJPk=";

This is probably one of the first occurrences where I say we should use finalAttrs and and override. Also instead of doing if else we should move this into a default.nix which calls the generic.nix.

I imagine something like https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/libmicrohttpd but having all the versions in one file named default.nix rather than multiple files.
