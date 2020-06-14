From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sun, 14 Jun 2020 11:21:04 +0000
Message-ID: <90257.rc439819060@nixpkgs.nixlore.dev>
In-Reply-To: <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev> <90257.patch.61597f8734cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#discussion_r439819060
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -403,6 +431,14 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
>              else:
>                  submodule_attr = ""
>  
> +            if plugin.description:

```suggestion
            if plugin.description is not None:
```

I don't like relying on truthiness of `None`. Its very implicit and error-prone.
