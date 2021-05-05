From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Wed, 05 May 2021 08:59:06 +0000
Message-ID: <121497.rc626393151@nixpkgs.nixlore.dev>
In-Reply-To: <121497.patch.cad7a9793d9a@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev> <121497.patch.cad7a9793d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#discussion_r626393151
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      Goss is a YAML based serverspec alternative tool for validating a server’s configuration.
> +      It eases the process of writing tests by allowing the user to generate tests from the current system state.
> +      Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
> +    '';
> +    license = lib.licenses.asl20;
> +    platforms = with lib.platforms; linux;
> +    maintainers = with lib.maintainers; [ hyzual ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/aelsabbahy/goss/";
    changelog = "https://github.com/aelsabbahy/goss/releases/tag/v${version}";
    description = "Quick and easy server validation";
    longDescription = ''
      Goss is a YAML based serverspec alternative tool for validating a server’s configuration.
      It eases the process of writing tests by allowing the user to generate tests from the current system state.
      Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
    '';
    license = licenses.asl20;
    platforms = platforms.linux;
    maintainers = with maintainers; [ hyzual ];
  };
```

Setting `with lib;` on the `meta` can help to clean things up a bit.
Can also add a changelog line.

You can also remove the `platform` line if you like, `buildGoModule` will default it to linux & darwin but since `goss` is only in alpha for darwin right now that's up to you.

I'm happy to join you as a maintainer if you'd like (I'm down as `jk`); also up to you :slightly_smiling_face: I can add myself after this PR is merged if that's easier
