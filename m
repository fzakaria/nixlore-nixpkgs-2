From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Thu, 04 May 2023 23:13:25 +0000
Message-ID: <229639.rc1185592662@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1184967823@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1184967823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1185592662
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -0,0 +1,38 @@
> [...]
> +      removeDistribute
> +        (removeRecurseForDerivations
> +          (checkInPkgs n alias)))
> +      aliases;
> +in
> +
> +mapAliases ({
> +  "@githubnext/github-copilot-cli" = throw "'nodePackages.@githubnext/github-copilot-cli' has been promoted to a top-level 'github-copilot-cli' attribute"; # Added 2023-05-02

I've pushed an update to allow aliasing outside of the package set now!

> Normally aliases just continue to work for one release and are then converted into a throw.

(Side note, but I left it as I did initially since python-aliases.nix seemed to just immediately make it a throw if the package moved outside of the set. This is more of a special case though since ideally everything just gets moved out of the `nodePackages` set, so having non-throw, non-local aliases makes sense)
