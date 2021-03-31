From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pomerium: init at 0.13.3
Date: Wed, 31 Mar 2021 15:58:35 +0000
Message-ID: <108745.rc605023379@nixpkgs.nixlore.dev>
In-Reply-To: <108745.rc605019109@nixpkgs.nixlore.dev>
References: <108745@nixpkgs.nixlore.dev> <108745.rc605019109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108745#discussion_r605023379
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/default.nix b/pkgs/servers/http/pomerium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      Version = "v${version}";
> +      BuildMeta = "nixpkgs";
> +      ProjectName = "pomerium";
> +      ProjectURL = "github.com/pomerium/pomerium";
> +    };
> +    varFlags = concatStringsSep " " (mapAttrsToList (name: value: "-X github.com/pomerium/pomerium/internal/version.${name}=${value}") setVars);
> +  in [
> +    "-ldflags=${varFlags}"

Doesn't seem to be set in pkgs/development/go-modules/generic/default.nix as a default, so it's not like we're overriding it off, I think?
