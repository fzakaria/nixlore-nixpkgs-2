From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Sat, 04 Feb 2023 23:44:17 +0000
Message-ID: <212712.rc1096600154@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1096596452@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1096596452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1096600154
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,126 @@
> [...]
> +      cp "$icon" "$dir"/${common.icon}.png
> +    done
> +    popd
> +  '';
> +
> +  meta = common.meta // (with lib; {
> +    maintainers = with maintainers; [ amarshall kiwi ];
>      platforms = [ "x86_64-linux" ];

FWIW:

- Kept the same platforms from the bin build
- Upstream only provides x64 on Linux
- Arch community and AUR packages that build from source only build for x64 (a brief attempt to find other popular source-build packaging turned up dry)

In theory aarch64-linux should work, but I’m wary of supporting platforms that upstream doesn’t support. I suppose we could add darwin platforms, but I don’t have a great setup to test them.
