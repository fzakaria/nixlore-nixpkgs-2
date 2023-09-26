From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:24:12 +0000
Message-ID: <254813.rc1337557774@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337557774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
> @@ -0,0 +1,36 @@
> [...]
> +      install -D $src/doc/rp.1 $out/share/man/man1/rp.1
> +      wrapProgram $out/bin/rp --prefix PATH : ${lib.makeBinPath rpDependencies}
> +    '';
> +
> +  meta = {
> +    inherit (rosenpass.meta) homepage license maintainers;
> +    description = rosenpass.meta.description + " This package contains `rp`, which is a script that wraps the `rosenpass` binary.";
> +  };

```suggestion
  meta = rosenpass.meta // {
    description = rosenpass.meta.description + " This package contains `rp`, which is a script that wraps the `rosenpass` binary.";
  };
```
so we make sure that we don't forget anything which might be added in the future
