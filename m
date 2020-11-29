From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-bd: init at 1.02
Date: Sun, 29 Nov 2020 03:04:02 +0000
Message-ID: <92325.rc532142167@nixpkgs.nixlore.dev>
In-Reply-To: <92325.patch.1c3580eb58ab@nixpkgs.nixlore.dev>
References: <92325@nixpkgs.nixlore.dev> <92325.patch.1c3580eb58ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92325#discussion_r532142167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/bash-bd/default.nix b/pkgs/shells/bash/bash-bd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = {
> +    description = "Quickly go back to a specific parent directory in bash instead of typing `cd ../../..` redundantly";
> +    homepage = "https://github.com/vigneshwaranr/bd";
> +    license = stdenv.lib.licenses.mit;
> +
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = [ stdenv.lib.maintainers.adamse ];
> +  };

```suggestion
  meta = with lib; {
    description = "Quickly go back to a specific parent directory in bash instead of typing `cd ../../..` redundantly";
    homepage = "https://github.com/vigneshwaranr/bd";
    license = stdenv.lib.licenses.mit;
    platforms = platforms.unix;
    maintainers = with maintainers; [ adamse ];
  };
```
