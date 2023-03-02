From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 13:48:24 +0000
Message-ID: <219155.rc1123126167@nixpkgs.nixlore.dev>
In-Reply-To: <219155.rc1123057503@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.rc1123057503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123126167
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -49,6 +51,8 @@
>  , testers
>  }:
>  
> +assert withGtkDoc -> withIntrospection;

It was actually [introduced](https://github.com/NixOS/nixpkgs/pull/72269) to avoid building the documentation on Darwin, and then later modified to also be disabled when cross compiling.  So I'm happy to try getting rid of it, but that problem might not have been resolved.  We'll have to test.
