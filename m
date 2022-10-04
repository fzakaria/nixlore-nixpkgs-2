From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 20:21:43 +0000
Message-ID: <172736.rc987296309@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r987296309
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -394,3 +394,114 @@ buildImage {
> [...]
> +
> +    Similarly, you can extend the image initialization script by extending `shellHook`
> +
> +`name` _optional_
> +
> +: The name of the resulting image.
> +
> +    *Default:* the `drv`'s name + `"-env"`

Would it be fair to use Nix language here? You use it below. It's not as clear-cut as `pkgs.something`, but we mention `drv` right next to this.

```suggestion
    *Default:* `drv.name + "-env"`
```
