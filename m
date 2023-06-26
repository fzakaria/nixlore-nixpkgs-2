From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Mon, 26 Jun 2023 11:54:17 +0000
Message-ID: <239622.rc1242077394@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240918200@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240918200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1242077394
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-dotnet-lockfiles.nix b/maintainers/scripts/update-dotnet-lockfiles.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  packages =
> +    packagesWith (pkgs: pkgs ? fetch-deps) pkgs;
> +
> +  helpText = ''
> +    Please run:
> +
> +        % nix-shell maintainers/scripts/update-dotnet-lockfiles.nix

@raphaelr I believe this is the only outstanding comment.  I've been setting `NIXPKGS_ALLOW_INSECURE=1` to deal with it.

We could add something to filter the packages, but personally I'd prefer to have full coverage when I use it.  I could also try to upgrade the insecure things, but I think that would be better as a separate PR.
