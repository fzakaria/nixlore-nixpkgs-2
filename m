From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Tue, 04 Apr 2023 10:12:29 +0000
Message-ID: <222633.rc1157030481@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156563231@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156563231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1157030481
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  pak2 = fetchAsset
> +    { asset = "pak2.pk3";
> +    sha256 = "a48ab749a1a12ab4d9137286b1f23d642c29da59845b2bafc8f64e052cf06f3e";
> +    };
> +  fakeGit = writeScriptBin "git" ''
> +    #! ${stdenv.shell} -e
> +    if [ "$1" = "describe" ]; then
> +      if [ -r VERSION.txt ]; then

Ah, after re-reading your comment I realised what you meant. I guess that would be adding something like this:

```nix
patchPhase = ''
  substituteInPlace cmake/ETLVersion.cmake --replace old new
'';
```

The relevant part of the CMAKE file is copied below. I could replace the `${GIT_DESCRIBE}` and `${GIT_DESCRIBE_TAG}` with the `"${version}"`, but I think git failing in the `execute_process()`es might break the build.

```
execute_process(COMMAND git describe --abbrev=7
                WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
                OUTPUT_STRIP_TRAILING_WHITESPACE
                OUTPUT_VARIABLE GIT_DESCRIBE)
execute_process(COMMAND git describe --abbrev=0
                WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
                OUTPUT_STRIP_TRAILING_WHITESPACE
                OUTPUT_VARIABLE GIT_DESCRIBE_TAG)

if(GIT_DESCRIBE)
        set(ETL_CMAKE_VERSION ${GIT_DESCRIBE})
        set(ETL_CMAKE_VERSION_SHORT ${GIT_DESCRIBE_TAG})
```

We do already have `git` as a `nativeBuildInput` - I guess we can't just let it actually run?
