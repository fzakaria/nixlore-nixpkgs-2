From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Wed, 26 Jul 2023 15:44:41 +0000
Message-ID: <245073.rc1275168356@nixpkgs.nixlore.dev>
In-Reply-To: <245073.rc1274979768@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.rc1274979768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1275168356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  boost = pkgs.boost181.override {enableStatic = true;};
> +in
> +  stdenv.mkDerivation (finalAttrs: {
> +    pname = "localproxy";
> +    version = "3.1.0";
> +
> +    # causes redefinition of _FORTIFY_SOURCE
> +    hardeningDisable = ["fortify3"];

I see that this comment has been marked as resolved, but nothing has changed in your file.

Can you explain why this is needed at least?
