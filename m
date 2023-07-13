From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Thu, 13 Jul 2023 21:22:12 +0000
Message-ID: <240333.rc1263065720@nixpkgs.nixlore.dev>
In-Reply-To: <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
References: <240333@nixpkgs.nixlore.dev> <240333.patch.a9bef3d296c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333#discussion_r1263065720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -1,203 +1,119 @@
> [...]
> +  bazelFlags = [
> +    "--config=opt"
> +  ] ++ (if hostPlatform.system != buildPlatform.system
> +  then [
> +    "--config=${bazelHostConfigName.${hostPlatform.system}}"
> +  ]
> +    else []
> +  );

```suggestion
  ] ++ lib.optionals (hostPlatform.system != buildPlatform.system) [
    "--config=${bazelHostConfigName.${hostPlatform.system}}"
  ];
```
