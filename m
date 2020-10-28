From: "takagiy" <takagiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Wed, 28 Oct 2020 12:02:25 +0000
Message-ID: <101852.rc513388088@nixpkgs.nixlore.dev>
In-Reply-To: <101852.rc512771402@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.rc512771402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r513388088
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

> The files don't share anything major so we should do this. This would also require to move and rename the nix file.

Thank you. I've fixed it.

> Also wmderlandc builds on darwin but wanderland not:

Thank you again for your reviewing.
I finally found that that errors caused by the link-time optimization flag (`-flto`) defined in CMakeLists.txt. (https://github.com/aesophor/wmderland/blob/a40a3505dd735b401d937203ab6d8d1978307d72/CMakeLists.txt#L13) (#19098)

Hence, I must remove this linker option when the package is built on darwin. But I am not so clear how it's done. Could you give me an idea?
