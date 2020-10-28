From: "takagiy" <takagiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Wed, 28 Oct 2020 12:09:50 +0000
Message-ID: <101852.rc513392226@nixpkgs.nixlore.dev>
In-Reply-To: <101852.rc512771402@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.rc512771402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r513392226
X-GitHub-Login: takagiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24191,6 +24191,10 @@ in
>  
>    wmctrl = callPackage ../tools/X11/wmctrl { };
>  
> +  wmderland = callPackage ../applications/window-managers/wmderland { };
> +
> +  wmderlandc = callPackage ../applications/window-managers/wmderland/ipc-client.nix {};

I think that one possible solution is to write a patch to remove that option and to fetch (or placing the patch in the nixpkgs repository and loading it directly) and to apply it when the building platforms matches with darwin. How do you feel about it?

EDIT:
I pushed expressions to do that.
