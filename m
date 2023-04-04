From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directfb: make reproducible
Date: Tue, 04 Apr 2023 21:32:36 +0000
Message-ID: <224687.rc1157790263@nixpkgs.nixlore.dev>
In-Reply-To: <224687.patch.5241ee98da2b@nixpkgs.nixlore.dev>
References: <224687@nixpkgs.nixlore.dev> <224687.patch.5241ee98da2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224687#discussion_r1157790263
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/directfb/default.nix b/pkgs/development/libraries/directfb/default.nix
> @@ -25,6 +25,14 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    # https://github.com/deniskropp/DirectFB/blob/master/src/core/Makefile.am#L15
> +    # BUILDTIME is embedded in the result
> +    # if switching to cmake then a similar substitution has to be done
> +    substituteInPlace src/core/Makefile.am \
> +      --replace '`date -u "+%Y-%m-%d %H:%M"`' "`date -u \"+%Y-%m-%d %H:%M\" --date="@''${SOURCE_DATE_EPOCH}"`"

Is it intentional to let the date expand at substitution time as opposed to "make" time (2nd parameter to --replace is in double quotes instead of single quotes)?
