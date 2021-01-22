From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:28:23 +0000
Message-ID: <110473.rc562629992@nixpkgs.nixlore.dev>
In-Reply-To: <110473.rc562605940@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.rc562605940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562629992
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cd ../
> +    mkdir -p $out/man/man1
> +    find ./doc -name '*.md' | while read markdown_path; do
> +      go-md2man \
> +        -in $markdown_path \
> +        -out $out/man/man1/$(basename -s .md $markdown_path)
> +    done
> +  '';

Default sourceRoot is only the dirname and not the path, sorry.
