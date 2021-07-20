From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Tue, 20 Jul 2021 03:55:50 +0000
Message-ID: <129559.rc672787147@nixpkgs.nixlore.dev>
In-Reply-To: <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev> <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#discussion_r672787147
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -72,4 +74,6 @@ in {
>  
>      environment.systemPackages = [ pkgs.thelounge ];
>    };
> +
> +  imports = [ (mkRemovedOptionModule [ "private" ] [ "public" ]) ];

```suggestion
  imports = [ (mkRemovedOptionModule [ "services" "thelounge" "private" ] "The option was renamed to `services.thelounge.public`, to follow upstream.") ];
```

The usage here is wrong. This looks for an option with a fully qualified name `private`. Additionally, it tries to coerce a list `[ "public" ]` into the error message.
