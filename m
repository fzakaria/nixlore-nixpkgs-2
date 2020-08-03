From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on coreutils
Date: Mon, 03 Aug 2020 04:14:23 +0000
Message-ID: <94578.rc464185443@nixpkgs.nixlore.dev>
In-Reply-To: <94578.patch.17b3596bf8b4@nixpkgs.nixlore.dev>
References: <94578@nixpkgs.nixlore.dev> <94578.patch.17b3596bf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94578#discussion_r464185443
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -196,7 +196,7 @@ in stdenv.mkDerivation {
>    '' + ''
>  
>      # libredirect causes chromium to deadlock on startup
> -    export LD_PRELOAD="\$(echo -n "\$LD_PRELOAD" | tr ':' '\n' | ${gnugrep}/bin/grep -v /lib/libredirect\\\\.so$ | tr '\n' ':')"
> +    export LD_PRELOAD="\$(echo -n "\$LD_PRELOAD" | ${coreutils}/bin/tr ':' '\n' | ${gnugrep}/bin/grep -v /lib/libredirect\\\\.so$ | ${coreutils}/bin/tr '\n' ':')"

Please always comment _why_. You already wrote it into the PR :)
