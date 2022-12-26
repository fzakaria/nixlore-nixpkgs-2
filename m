From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: init at 1.18.0-rc1-1
Date: Mon, 26 Dec 2022 21:04:11 +0000
Message-ID: <207796.rc1057344440@nixpkgs.nixlore.dev>
In-Reply-To: <207796.patch.14d25dc0ef0c@nixpkgs.nixlore.dev>
References: <207796@nixpkgs.nixlore.dev> <207796.patch.14d25dc0ef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207796#discussion_r1057344440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  postInstall = old.postInstall + ''
> +    mv $out/bin/{${old.pname},${pname}}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A self-hosted lightweight software forge";
> +    homepage = "https://forgejo.org";
> +    changelog = "https://codeberg.org/${pname}/${pname}/releases/tag/v${version}";

```suggestion
    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
```
