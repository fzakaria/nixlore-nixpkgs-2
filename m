From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Wed, 18 Aug 2021 21:31:07 +0000
Message-ID: <134627.rc691618447@nixpkgs.nixlore.dev>
In-Reply-To: <134627.patch.a16be86326e2@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev> <134627.patch.a16be86326e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#discussion_r691618447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
> +    "-DCMAKE_BUILD_TYPE=Release"
> +    "-DOSQUERY_VERSION=${version}"
> +  ] ++ (if buildAws then [] else ["-DOSQUERY_BUILD_AWS=OFF"])
> +    ++ (if buildBpf then [] else ["-DOSQUERY_BUILD_BPF=OFF"]);

```suggestion
  ] ++ lib.optional (!buildAws) "-DOSQUERY_BUILD_AWS=OFF"
    ++ lib.optional (!buildBpf) "-DOSQUERY_BUILD_BPF=OFF";
```
