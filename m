From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Mon, 02 Oct 2023 05:18:20 +0000
Message-ID: <255688.rc1342288612@nixpkgs.nixlore.dev>
In-Reply-To: <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342288612
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "yunfachi";
> +    repo = "yunfaAvatar";
> +    rev = version;
> +    hash = "sha256-s381fD+Zr4CdeHCz8glvC+0wnDiFzn32/iFSrc5p05U=";
> +  };
> +
> +  strictDeps = true;
> +  buildInputs = [bash imagemagick];

These are used at runtime, correct? If so, you need to use `makeWrapper` to add them to PATH for the actual executable.
