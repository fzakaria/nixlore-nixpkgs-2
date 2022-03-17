From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 17 Mar 2022 23:01:24 +0000
Message-ID: <147077.rc829576830@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc827841608@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc827841608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r829576830
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -477,6 +574,20 @@ rec {
> [...]
> +      showAttrPath [ "foo" "10" "bar" ]
> +      => "foo.\"10\".bar"
> +      showAttrPath []
> +      => "<root attribute path>"
> +  */
> +  showAttrPath = path:
> +    if path == [] then "<root attribute path>"
> +    else concatMapStringsSep "." escapeNixIdentifier path;

See https://github.com/NixOS/nixpkgs/commit/124cccbe3b63122733e02e41e45a383ec48752fd
