From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Mon, 20 Nov 2023 20:58:47 +0000
Message-ID: <252999.rc1399741110@nixpkgs.nixlore.dev>
In-Reply-To: <252999.patch.a7543a03bbe4@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev> <252999.patch.a7543a03bbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1399741110
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  # wrap manually, because we need lower case excutables
> +  dontDotnetFixup = true;
> +
> +  preFixup = ''
> +    # remove binaries for other platform, like upstream does
> +    pushd $out/lib/${pname}
> +    rm -f *.x86.dll *.x64.dll

```suggestion
    rm -f *.dll
```
Still a bunch of files left

Also, is the `-f` needed?
