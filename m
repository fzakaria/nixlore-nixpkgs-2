From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Thu, 04 May 2023 13:07:57 +0000
Message-ID: <229639.rc1184990357@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1184967823@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1184967823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1184990357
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

I think @SuperSandro2000 means non-throw aliases. Like python-aliases, you can only alias to other names within the set

I can add a `pkgs` argument to the file, though, since this is somewhat a special case for aliasing, and allow aliasing outside of the set if we really want

I'm mostly indifferent so how do you two feel about that?
