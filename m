From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 18 Jan 2021 01:03:55 +0000
Message-ID: <109561.rc559269148@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559269148
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,342 @@
> [...]
> +        description = ''
> +          The directory where matrix-dendrite stores its stateful data such as
> +          certificates, media and uploads.
> +        '';
> +      };
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;

Not that it matters very much, but I'm seeing this a lot. Freeform modules aren't needed if the submodule doesn't declare any options. In this case this is equivalent to just
```nix
{
  type = settingsFormat.type;
}
```
