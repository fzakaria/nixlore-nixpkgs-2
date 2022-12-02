From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgrest: 9.0.1 -> 10.1.1
Date: Fri, 02 Dec 2022 15:47:19 +0000
Message-ID: <204112.rc1038276839@nixpkgs.nixlore.dev>
In-Reply-To: <204112.rc1038217341@nixpkgs.nixlore.dev>
References: <204112@nixpkgs.nixlore.dev> <204112.rc1038217341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204112#discussion_r1038276839
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2313,4 +2312,15 @@ self: super: {
>    # multiple bounds too strict
>    co-log-polysemy = doJailbreak super.co-log-polysemy;
>    co-log-polysemy-formatting = doJailbreak super.co-log-polysemy-formatting;
> +
> +  # 2022-12-02: Needs newer postgrest package

Then I'd do:

```suggestion
  # 2022-12-02: Needs newer postgrest package
  # 2022-12-02: Hackage release lags behind actual releases: https://github.com/PostgREST/postgrest/issues/2275
  # 2022-12-02: Too strict bounds: https://github.com/PostgREST/postgrest/issues/2580
  # 2022-12-02: Tests require running postresql server
```

Note that `dontCheck` could be removed if #168932 is used, but this depends on the test suite accepting unix sockets as a pg connection. In any case it's not required.
