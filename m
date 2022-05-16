From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 16 May 2022 16:30:21 +0000
Message-ID: <172736.rc873934150@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc873874868@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc873874868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r873934150
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,108 @@ buildImage {
> [...]
> +
> +    *Default:* the `drv`'s name + `"-env"`
> +
> +`tag` _optional_
> +
> +: Tag of the generated image.
> +
> +    *Default:* the output path's hash

I just copied the description from the other functions in this file. But indeed, it's completely undocumented what output path is used. For `buildImage` it appears to be the actual output path of `buildImage` itself. But for `streamLayeredImage`/`buildLayeredImage` (which this new function is using), the hash comes from a somewhat internal `-conf.json` derivation's output path. I feel like this should be fixed in a separate PR though.
