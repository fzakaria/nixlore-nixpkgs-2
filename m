From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globaleaks: init at 4.13.0
Date: Wed, 13 Sep 2023 10:58:43 +0000
Message-ID: <252335.rc1324341581@nixpkgs.nixlore.dev>
In-Reply-To: <252335.patch.5e32c0b63be9@nixpkgs.nixlore.dev>
References: <252335@nixpkgs.nixlore.dev> <252335.patch.5e32c0b63be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252335#discussion_r1324341581
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/globaleaks/default.nix b/pkgs/servers/web-apps/globaleaks/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +    # Errro with conflicting versions of stylelint, using `15.10.2`.
> +    postPatch = ''
> +      substituteInPlace npm-shrinkwrap.json \
> +      --replace '"stylelint": "15.10.3",' '"stylelint": "15.10.2",'
> +
> +      substituteInPlace package.json \
> +      --replace '"stylelint": "15.10.3",' '"stylelint": "15.10.2",'

```suggestion
    # Error with conflicting versions of stylelint, using `15.10.2`.
    postPatch = let
      bad = "15.10.3";
      good = "15.10.2";
    in ''
      substituteInPlace npm-shrinkwrap.json \
        --replace '"stylelint": "${bad}"' '"stylelint": "${good}"'

      substituteInPlace package.json \
        --replace '"stylelint": "${bad}"' '"stylelint": "${good}"'
```
