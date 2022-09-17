From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:57:49 +0000
Message-ID: <191532.rc973612209@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973612209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    makeWrapper $out/lib/tandoor-recipes/manage.py $out/bin/tandoor-recipes \
> +      --prefix PYTHONPATH : "$PYTHONPATH"
> +
> +    runHook postInstall
> +  '';
> +
> +  doCheck = true;
> +  checkInputs = with python.pkgs.pythonPackages; [

```suggestion
  checkInputs = with python.pkgs; [
```
