From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inklecate: switch to source release
Date: Tue, 18 Jan 2022 19:30:33 +0000
Message-ID: <154991.rc787082556@nixpkgs.nixlore.dev>
In-Reply-To: <154991.rc787033613@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev> <154991.rc787033613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991#discussion_r787082556
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -1,54 +1,42 @@
> [...]
> -    license         = licenses.mit;
> -    platforms       = platforms.unix;
> -    maintainers     = with maintainers; [ shreerammodi ];
> +    '';
> +    homepage = "https://www.inklestudios.com/ink/";
> +    downloadPage = "https://github.com/inkle/ink/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

In the [ArchiSteamFarm package](https://github.com/legendofmiracles/nixpkgs/blob/7d1d2fe2f8c930dac1ea34b34b26979e4c5658fc/pkgs/applications/misc/ArchiSteamFarm/default.nix#L26) I had the same error, fixed it by having separate dependency files for each platform. 

Maybe the [update script](https://github.com/legendofmiracles/nixpkgs/blob/7d1d2fe2f8c930dac1ea34b34b26979e4c5658fc/pkgs/applications/misc/ArchiSteamFarm/updater.sh#L29) I wrote can help with generating it for all platforms, even when the machine isn't native to it, through binfmt. 

Though in total, that would make for 4 dependency files here :/.. feels like a bit much
