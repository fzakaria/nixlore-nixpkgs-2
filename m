From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Sat, 06 May 2023 14:30:28 +0000
Message-ID: <205954.rc1186705071@nixpkgs.nixlore.dev>
In-Reply-To: <205954.patch.7a6a78c9700c@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.patch.7a6a78c9700c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1186705071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -1,73 +1,115 @@
> [...]
> +      done
> +    '') buildInputs))
> +  + ''
> +    # fix the launcher
> +    rm -f "$out/bin/insync"
> +    makeWrapper $out/lib/insync/insync $out/bin/insync \
> +      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH \
> +      --prefix XDG_DATA_DIRS : $out/share

```suggestion
      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH:$out/share
```
