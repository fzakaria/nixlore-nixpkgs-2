From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamviewer: 15.29.7 -> 15.35.7
Date: Tue, 22 Nov 2022 13:19:02 +0000
Message-ID: <202323.rc1029317054@nixpkgs.nixlore.dev>
In-Reply-To: <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
References: <202323@nixpkgs.nixlore.dev> <202323.patch.b3000f661be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202323#discussion_r1029317054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -21,19 +39,36 @@ mkDerivation rec {
> [...]
>        $out/share/teamviewer/tv_bin/xdg-utils \
>        $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
>  
> +    # Teamviewer packages its own qt library files
> +    # most of them can be replaced by nixpkgs libraries, but the following need to be used beginning at version 15.35.7 because
> +    # teamviewer will not start without them. Either stalling at startup or even segfaulting. In the logfiles, some missing qt libraries
> +    # can be observed, although they are present from nixpkgs. AutoPatchElf will automatically choose the included libraries, if present.
> +    # See https://github.com/NixOS/nixpkgs/pull/202024

```suggestion
    # Teamviewer packages its own qt library files.
    # Most of them can be replaced by nixpkgs libraries, but the following need to be used beginning at version 15.35.7
    # because teamviewer will not start without them, either stalling at startup or even segfaulting. In the logfiles, some missing qt libraries
    # can be observed, although they are present from nixpkgs. AutoPatchelfHook will automatically choose the included libraries, if present.
    # See https://github.com/NixOS/nixpkgs/pull/202024
```
