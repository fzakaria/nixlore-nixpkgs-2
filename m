From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: cleanup, consistency and redistributable attribute
Date: Wed, 21 Jul 2021 10:09:27 +0000
Message-ID: <130862.rc673841872@nixpkgs.nixlore.dev>
In-Reply-To: <130862.rc673745979@nixpkgs.nixlore.dev>
References: <130862@nixpkgs.nixlore.dev> <130862.rc673745979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130862#discussion_r673841872
X-GitHub-Login: Atemu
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

I guess it would but that would also mean any Free license that doesn't have an spdx identifier would be unfree by default which I'm not sure we'd want.
