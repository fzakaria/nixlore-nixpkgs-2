From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulumi: init at 3.25.1
Date: Mon, 28 Mar 2022 13:36:06 +0000
Message-ID: <163062.rc836438274@nixpkgs.nixlore.dev>
In-Reply-To: <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
References: <163062@nixpkgs.nixlore.dev> <163062.patch.3510fba9b0b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163062#discussion_r836438274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      --replace '$(shell cd ../../ && pulumictl get version --language python)' '${version}'
> +
> +    substituteInPlace ../requirements.txt \
> +      --replace 'pylint==2.10.2' 'pylint>=2.10.2'
> +
> +    substituteInPlace setup.py \
> +      --replace "$" "" \
> +      --replace "{VERSION}" "${version}"

I don't understand why we replace $. The following is easier to understand and should do the same.

```suggestion
      --replace "0.0.0" "${version}"
```
