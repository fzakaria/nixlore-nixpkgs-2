From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grc: add support for absolute store paths
Date: Thu, 21 Sep 2023 23:01:08 +0000
Message-ID: <256581.rc1333678184@nixpkgs.nixlore.dev>
In-Reply-To: <256581.patch.028231c095f7@nixpkgs.nixlore.dev>
References: <256581@nixpkgs.nixlore.dev> <256581.patch.028231c095f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256581#discussion_r1333678184
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
> @@ -21,6 +21,10 @@ buildPythonApplication rec {
>        substituteInPlace $f \
>          --replace /usr/local/ $out/
>      done
> +
> +    # Support for absolute store paths.
> +    substituteInPlace grc.conf \
> +      --replace "^([/\w\.]+\/)" "^([/\w\.\-]+\/)"

Needs a better comment/commit message explaining what is being done
