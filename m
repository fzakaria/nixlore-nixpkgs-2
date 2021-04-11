From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sun, 11 Apr 2021 06:50:01 +0000
Message-ID: <118950.rc611141106@nixpkgs.nixlore.dev>
In-Reply-To: <118950.rc611050015@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev> <118950.rc611050015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#discussion_r611141106
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11586,7 +11586,8 @@ in
>    inherit (beam.interpreters)
>      erlang erlangR23 erlangR22 erlangR21 erlangR20 erlangR19 erlangR18
>      erlang_odbc erlang_javac erlang_odbc_javac erlang_basho_R16B02
> -    elixir elixir_1_11 elixir_1_10 elixir_1_9 elixir_1_8 elixir_1_7;
> +    elixir elixir_1_11 elixir_1_10 elixir_1_9 elixir_1_8 elixir_1_7
> +    elixir_ls;

I ran into an interesting problem here.
You can recursively add packages, that was not a problem.
The solution looked something like
```
beam = (let
   packages = callPackage ./beam-packages.nix { };
   interpreters = packages.interpreters;
in 
   packages // removeAttrs interpreters [ "lfe" "lfe_1_2" "lfe_1_3" ]);
```

However you still need to inherit those. I haven't found a way to recursively inherit something.
So unless I am missing something, we need to keep the current syntax
