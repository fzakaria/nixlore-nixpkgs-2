From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Mon, 10 Oct 2022 21:32:28 +0000
Message-ID: <194578.rc991653192@nixpkgs.nixlore.dev>
In-Reply-To: <194578.rc990998474@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev> <194578.rc990998474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#discussion_r991653192
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -46,19 +51,20 @@ let
> [...]
> +    sha256 = "sha256-+4H1BjEgxqkAEvRyr2Tg3wXutnMvlYQEdT5jz644fMA=";
>      fetchSubmodules = true;
>    };
>  
>    patches = [
>      # Lets obs-browser build against CEF 90.1.0+
>      ./Enable-file-access-and-universal-access-for-file-URL.patch
> +    ./Provide-runtime-plugin-destination-as-relative-path.patch

It would be much cleaner if we could set it there but I don't think it'll work. If I understand qtWrapperArgs properly that set just gets turned into an envvar, but OBS_PLUGIN_DESTINATION isn't a runtime envvar, it's just a cmake variable built into a #define.

See: [Insertion from cmake into C](https://github.com/obsproject/obs-studio/blob/277dafab98c087c71deb005cbfaf9ea05be2efc8/libobs/obsconfig.h.in#L16), [Usage from C](https://github.com/obsproject/obs-studio/blob/277dafab98c087c71deb005cbfaf9ea05be2efc8/libobs/obs-nix.c#L57)
