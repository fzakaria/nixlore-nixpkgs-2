From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Tue, 13 Sep 2022 22:47:39 +0000
Message-ID: <190876.rc970141184@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc969240123@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc969240123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r970141184
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/linux.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dontBuild = true;
> +  dontWrapGApps = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    cp -r usr $out
> +
> +    # Environment variable fixes a blank window on nvidia:

Would you mind pinging the people who originally rejected it? I really think this is a valuable thing to add, and would love to know why they're against it.


We also have a ton of wrappers setting environment variables for stuff like wayland support, I think I've seen nvidia specifically before as well. 

You can probably also check from the wrapper what display driver is being used, and only set the variable if its nvidia. Then we fix the issue that is a significant margin of our userbase having to look through upstream issues and create their own wrappers, while we dont influence the people this doesn't effect.
