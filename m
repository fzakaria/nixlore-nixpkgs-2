From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 08 Jan 2023 11:19:10 +0000
Message-ID: <209652.rc1064124812@nixpkgs.nixlore.dev>
In-Reply-To: <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.patch.dd285ece26cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1064124812
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "manateelazycat";
> +    repo = "lsp-bridge";
> +    inherit rev;
> +    sha256 = "sha256-sB5niigN0rdtqeprlZAJEKgAuQDkcUMbbL9yTnrdoLg=";
> +  };
> +
> +  patches = [ ./wrapper.patch ];

Could this be replaced with a `substituteInPlace` call instead of a patch?
Patches tend to break more often than a find/replace.
