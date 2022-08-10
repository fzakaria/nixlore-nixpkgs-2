From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Wed, 10 Aug 2022 15:17:29 +0000
Message-ID: <185327.rc942584441@nixpkgs.nixlore.dev>
In-Reply-To: <185327.patch.b7dbbc9c8fd1@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev> <185327.patch.b7dbbc9c8fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#discussion_r942584441
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -55,7 +57,8 @@
>  
>  # The type of build to perform. This is passed to `dotnet` with the `--configuration` flag. Possible values are `Release`, `Debug`, etc.
>  , buildType ? "Release"
> -# If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet
> +# If set to true, builds the application as a self-contained - removing the runtime dependency on dotnet.
> +# Use null if the dotnet version you need does not support the `--self-contained` (or `--no-self-contained`) flag.

Please try with https://github.com/NixOS/nixpkgs/pull/185021, the changes in that PR should fix this flag for dotnet <6. Then, this `null` logic can be simplified.
