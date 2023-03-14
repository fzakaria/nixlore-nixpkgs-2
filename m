From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 14 Mar 2023 23:08:49 +0000
Message-ID: <210423.rc1136333227@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1136333227
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -100,6 +102,20 @@ let
> [...]
> +  # - root: The filesystem root of the path, generally `/`
> +  # - components: All the path components of the path
> +  #
> +  # This is similar to `splitString "/" (toString path)` but safer
> +  # because it can distinguish different filesystem roots
> +  deconstructPath =
> +    let
> +      go = components: path:

The naming nit from the other PR still holds 😛
