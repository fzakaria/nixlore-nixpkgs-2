From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 18:49:02 +0000
Message-ID: <118000.rc604350180@nixpkgs.nixlore.dev>
In-Reply-To: <118000.rc603864078@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.rc603864078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r604350180
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,164 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    inherit majorVersion minorVersion maintenanceVersion;
> +    site = "share/julia/site/v${majorVersion}.${minorVersion}";
> +  };
> +
> +  meta = {

I believe we actually have a `with lib;` all the way up in line 16: https://github.com/NixOS/nixpkgs/pull/118000/files?file-filters%5B%5D=.nix&file-filters%5B%5D=.py#diff-108b1b5f124b298e85e1ddd222047f1acdbb4d87916e0ffd051637d16ccc261fR16.

Let me take a look at cleaning this up a bit...
