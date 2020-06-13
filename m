From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sat, 13 Jun 2020 21:19:19 +0000
Message-ID: <90257.rc439770233@nixpkgs.nixlore.dev>
In-Reply-To: <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev> <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#discussion_r439770233
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -403,6 +423,12 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
>              else:
>                  submodule_attr = ""
>  
> +            if plugin.description:
> +                escaped_description = plugin.description.replace('"', r'\"')  # good enough
> +                description_attr = f'\n    description = "{escaped_description}";'

```suggestion
                description_attr = f'\n    meta.description = "{escaped_description}";'
```
