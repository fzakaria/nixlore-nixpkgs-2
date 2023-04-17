From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Mon, 17 Apr 2023 12:46:38 +0000
Message-ID: <226218.rc1168635095@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1167433115@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1167433115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1168635095
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +# when we set `configureFlags`.
> +, extraEnableFlags ? {
> +  /* The format is as follows:
> +  dnd = true;
> +  iiimf = false;
> +  scim = false;
> +  */
> +}

> Even GNUradio's `features ? {}` argument doesn't allow to add / delete buildInputs directly via `.override`. I think it's too much to ask from such an interface.

Sure. My point is that because free-form GNUradio-style feature enablement doesn't give you as much freedom as you'd think, having it free-form over fixed `enableFooFeature` arguments is less of a benefit. I think it might still win out though. Perhaps I'll refactor ffmpeg's fixed feautre flag flood to this pattern too.
