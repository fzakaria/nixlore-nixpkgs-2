From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp-ipfs-api: 2017-01-04 -> 2022-01-30, unbreak build, rename to cpp-ipfs-client-api
Date: Wed, 18 May 2022 15:54:49 +0000
Message-ID: <173197.rc876071668@nixpkgs.nixlore.dev>
In-Reply-To: <173197.patch.63104fa467ee@nixpkgs.nixlore.dev>
References: <173197@nixpkgs.nixlore.dev> <173197.patch.63104fa467ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173197#discussion_r876071668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-ipfs-http-client/default.nix b/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-/oyafnk4SbrvoCh90wkZXNBjknMKA6EEUoEGo/amLUo=";
> +  };
> +
> +  patches = [ ./unvendor-nlohmann-json.patch ];
> +
> +  postPatch = ''
> +  substituteInPlace CMakeLists.txt \
> +      --replace '# Fetch "JSON for Modern C++"' "include_directories(${nlohmann_json}/include)"

```suggestion
    substituteInPlace CMakeLists.txt \
      --replace '# Fetch "JSON for Modern C++"' "include_directories(${nlohmann_json}/include)"
```
