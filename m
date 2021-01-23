From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 20:09:24 +0000
Message-ID: <110620.rc563193749@nixpkgs.nixlore.dev>
In-Reply-To: <110620.rc563189325@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.rc563189325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563193749
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    IFS=:
> +    for path in $NODE_PATH; do
> +      ln -s $path/* node_modules/
> +    done
> +    IFS=$_IFS
> +
> +    # Don't exclude the javascript assets we're building.
> +    sed -i '/web_modules/d' MANIFEST.in

Is there a way to replace the whole line if there's a match with substituteInPlace?
