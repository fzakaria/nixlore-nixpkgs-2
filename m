From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Thu, 15 Sep 2022 00:11:09 +0000
Message-ID: <190876.rc971401887@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc969240123@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc969240123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r971401887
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

> Do you have anything specific in mind regarding detecting that a user is using nvidia proprietary drivers during the build ? (as we might not be using NixOS)

We would check `/run/opengl-driver/...` to make sure the end user is on NixOS, or read `/proc/driver/nvidia/version`. Maybe `__GLX_VENDOR_LIBRARY_NAME` could also be used, although I'm not sure that's set in all desktop environments.

> seems a bit against nix way of doing things.

I would disagree. Environment-specific workarounds are not great, but as discussed earlier this is also commonly done for things like wayland compatibility. I don't see how an nvidia workaround is different. If we can ensure a package will work on all systems we deploy it to, in my opinion we should.

@SuperSandro2000 what is your point of view on this? Does not setting the environment variable on non-nvidia systems change your opinion?
