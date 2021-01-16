From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sat, 16 Jan 2021 09:20:22 +0000
Message-ID: <94661.rc558830715@nixpkgs.nixlore.dev>
In-Reply-To: <94661.rc478656999@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev> <94661.rc478656999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#discussion_r558830715
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace iterfzf/__init__.py \
> +                      --replace "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else 'fzf'" \
> +                      "EXECUTABLE_NAME = 'fzf.exe' if sys.platform == 'win32' else '${fzf}/bin/fzf'"
> +  '';
> +

It looks like the sources have no tests. So, I'd say `pythonImportsCheck` is the best we can do right now.
