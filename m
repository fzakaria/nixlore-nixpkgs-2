From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 12:57:13 +0000
Message-ID: <219155.rc1123057503@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.0913507b1360@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.0913507b1360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123057503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -49,6 +51,8 @@
>  , testers
>  }:
>  
> +assert withGtkDoc -> withIntrospection;

Perhaps just use a single `withIntrospection` flag? The `withGtkDoc` was only introduced for cross-compilation purposes in the first place. I would like to keep the cross-compilation related changes as minimal as possible.
