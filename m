From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Mon, 31 Oct 2022 07:56:42 +0000
Message-ID: <198606.rc1009119954@nixpkgs.nixlore.dev>
In-Reply-To: <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev> <198606.patch.ca846a348f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#discussion_r1009119954
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
> @@ -0,0 +1,117 @@
> [...]
> +
> +        generated += f"""
> +      nativeBuildInputs = [ nodejs tree-sitter ];
> +      postFetch = "pushd $out && tree-sitter generate && popd";"""
> +
> +    hash = subprocess.run(
> +        cmd, stdout=subprocess.PIPE, check=True, text=True
> +    ).stdout.strip()

```suggestion
    hash = subprocess.check_output(cmd, text=True).stdout.strip()
```
