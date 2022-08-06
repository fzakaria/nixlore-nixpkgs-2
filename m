From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Sat, 06 Aug 2022 13:14:42 +0000
Message-ID: <185148.rc939527416@nixpkgs.nixlore.dev>
In-Reply-To: <185148.rc939054785@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.rc939054785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r939527416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/nerd-dictation/default.nix b/pkgs/applications/accessibility/nerd-dictation/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postPatch = ''
> +    cd package/python
> +  '';
> +
> +  # No tests.
> +  doCheck = false;
> +
> +  # Broken for some reason.

> nerd_dictation-0.0.0.dist-info

The version number is not set correct.

https://github.com/ideasman42/nerd-dictation/blob/master/package/python/setup.py#L43

The version number is hardcoded to ``0.0.0`` which is the default value and should be treated as an error.
