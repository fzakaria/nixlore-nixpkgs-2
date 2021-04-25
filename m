From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Sun, 25 Apr 2021 19:40:34 +0000
Message-ID: <120596.rc619865766@nixpkgs.nixlore.dev>
In-Reply-To: <120596.r644174540@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev> <120596.r644174540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r619865766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/reStream/default.nix b/pkgs/applications/misc/remarkable/reStream/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rien";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "18z17chl7r5dg12xmr3f9gbgv97nslm8nijigd03iysaj6dhymp3";
> +  };
> +
> +  buildInputs = [ ffmpeg-full lz4 bash openssh ];

This doesn't do anything for a shell script, except for `bash` which I guess is patched in as the shebang. You should use `makeWrapper`.
