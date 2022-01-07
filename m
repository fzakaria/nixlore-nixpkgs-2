From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: init at 1.1.0
Date: Fri, 07 Jan 2022 16:36:46 +0000
Message-ID: <150431.rc780382875@nixpkgs.nixlore.dev>
In-Reply-To: <150431.patch.62c344c7a28b@nixpkgs.nixlore.dev>
References: <150431@nixpkgs.nixlore.dev> <150431.patch.62c344c7a28b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150431#discussion_r780382875
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/comma/default.nix b/pkgs/tools/package-management/comma/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  installPhase = ''
> +    install -Dm755 , -t $out/bin
> +    ln -s $out/bin/, $out/bin/comma
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nix-community/comma";
> +    description = "Comma runs software without installing it";

`meta.description` shouldn't start with the package name.

```suggestion
    description = "Run software without installing it";
```
