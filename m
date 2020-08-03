From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on coreutils
Date: Mon, 03 Aug 2020 10:31:06 +0000
Message-ID: <94578.rc464330165@nixpkgs.nixlore.dev>
In-Reply-To: <94578.rc464185443@nixpkgs.nixlore.dev>
References: <94578@nixpkgs.nixlore.dev> <94578.rc464185443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94578#discussion_r464330165
X-GitHub-Login: primeos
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

Do you mean in the Nix expression? I don't think that would be a good idea as the reason is pretty obvious and it would only make everything more verbose.
