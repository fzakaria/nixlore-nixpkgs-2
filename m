From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: cleanup, consistency and redistributable attribute
Date: Mon, 09 Aug 2021 18:58:48 +0000
Message-ID: <130862.rc685444888@nixpkgs.nixlore.dev>
In-Reply-To: <130862.rc673745979@nixpkgs.nixlore.dev>
References: <130862@nixpkgs.nixlore.dev> <130862.rc673745979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130862#discussion_r685444888
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1,44 +1,56 @@
> [...]
> -
> -in
> -
> -lib.mapAttrs (n: v: v // { shortName = n; }) ({
> +lib.mapAttrs (lname: lset: let
> +  defaultLicense = rec {
> +    shortName = lname;
> +    free = true; # Most of our licenses are Free, explicitly declare unfree additions as such!

I think I would prefer to set this explicitly to be sure. I agree that if we are going to have a default a global `true` is probably the best for simplicity.
