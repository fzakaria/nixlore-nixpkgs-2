From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 22:31:16 +0000
Message-ID: <118831.rc610163105@nixpkgs.nixlore.dev>
In-Reply-To: <118831.rc609998469@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.rc609998469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610163105
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -103,6 +105,31 @@ in stdenv.mkDerivation ({
> [...]
> +      set -ox errexit
> +      PATH=${
> +        lib.makeBinPath [
> +          common-updater-scripts
> +          coreutils
> +          git
> +          gnused
> +        ]

I'm fairly strongly in favor of multiple lines here as it makes future diffs easier to reason about. Evan, the author of Elm, had a good blog post about this a while back, but I can't seem to find it quickly. Can you help me understand your reasoning behind this suggestion?


**Edit**: Reading the full context, I don't feel strongly in this case. :+1:
