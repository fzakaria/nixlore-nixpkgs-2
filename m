From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Thu, 19 Nov 2020 06:54:06 +0000
Message-ID: <104160.rc526631462@nixpkgs.nixlore.dev>
In-Reply-To: <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r526631462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "shell";
> +    rev =  "${version}";
> +    sha256 = "sha256-gv9knhG1/HOUsIyPWfBRBpJWg/bfRXbbg/x2QDgSmls=";
> +  };
> +
> +  buildInputs = [ glib nodePackages.typescript ];

these are likely just need for glibschemas and running ts
```suggestion
  nativeBuildInputs = [ glib nodePackages.typescript ];
```
