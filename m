From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: Add `waylandSupport` option
Date: Tue, 05 Jul 2022 22:38:39 +0000
Message-ID: <180287.rc914259755@nixpkgs.nixlore.dev>
In-Reply-To: <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
References: <180287@nixpkgs.nixlore.dev> <180287.patch.e294c98f0f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180287#discussion_r914259755
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -4,9 +4,15 @@
> [...]
> +  waylandSupport
>  }:
>  
> +let
> +  glfw-wayland = glfw.override {
> +    waylandSupport = true;
> +  };
> +in

I feel like the `let` `in` isn't ideal, but I wasn't aware of any other way to depend on `glfw-wayland`.

Would like some pointers.
