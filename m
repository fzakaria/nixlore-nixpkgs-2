From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 01:36:40 +0000
Message-ID: <194942.rc1140890181@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r1140890181
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    ln -s $out/balena $out/bin/balena
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "balena";

```suggestion
    mainProgram = "balena";
```
Please move mainProgram to bottom of meta. Having description at top is best. There is order to meta attributes. I know it may sound odd. But there are reasons for this. For example, `broken` is always last at meta so it doesn't create git conflicts when marking/unmarking broken.
