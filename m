From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Wed, 25 Nov 2020 14:48:41 +0000
Message-ID: <96368.rc530428529@nixpkgs.nixlore.dev>
In-Reply-To: <96368.rc529969639@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.rc529969639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r530428529
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      mv usr/* $out
> +      mv opt/LBRY $out/
> +
> +      # Otherwise it looks "suspicious"
> +      chmod -R g-w $out
> +
> +      for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
> +        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true

I did that because I was going off the Slack expression, which does that. Guess there are reasons that app needs to eat errors that this one doesn't.
