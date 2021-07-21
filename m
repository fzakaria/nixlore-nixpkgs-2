From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.licenses: cleanup, consistency and redistributable attribute
Date: Wed, 21 Jul 2021 07:56:53 +0000
Message-ID: <130862.rc673745979@nixpkgs.nixlore.dev>
In-Reply-To: <130862.patch.5e2c05abc3df@nixpkgs.nixlore.dev>
References: <130862@nixpkgs.nixlore.dev> <130862.patch.5e2c05abc3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130862#discussion_r673745979
X-GitHub-Login: mkg20001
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

It's mostly the spdx licenses that are free, so would `free = lset ? spdxId` (free if license has spdxId set) make sense?
