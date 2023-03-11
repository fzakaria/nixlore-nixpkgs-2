From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] microsoft-edge: Rewrite update script to use latest version
Date: Sat, 11 Mar 2023 07:46:28 +0000
Message-ID: <219395.rc1133048843@nixpkgs.nixlore.dev>
In-Reply-To: <219395.rc1132655498@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev> <219395.rc1132655498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395#discussion_r1133048843
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "{sri}";
> +  }};''')
> +
> +# Write the final expression
> +nix_expr = f'''{{{'  '.join(channel_strs)}
> +}}'''
> +with open('default.nix', 'w') as f:
> +  f.write(nix_expr)

Thank you very much. 

I'm trying to fix indentation following [https://stackoverflow.com/questions/57174866/preserving-indentation-in-a-triple-quoted-fstring](https://stackoverflow.com/questions/57174866/preserving-indentation-in-a-triple-quoted-fstring). I have also formatted the code with autopep8. Now indentation in `update.py` uses 4 spaces as [PEP 8](https://peps.python.org/pep-0008/) suggested.
