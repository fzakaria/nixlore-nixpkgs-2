From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 13:26:46 +0000
Message-ID: <150066.rc767754922@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767754922
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -21,11 +21,22 @@
>  # Unfortunately, dotnet has no method for doing this automatically.
>  # If unset, all executables in the projects root will get installed. This may cause bloat!
>  , executables ? null
> +# Pack module as nupkg and push it to `$out/share`. Disabled by default

Nit: I wouldn't bother spelling out that this is disabled by default because that's obvious on the very next line.
