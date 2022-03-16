From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 16 Mar 2022 10:18:27 +0000
Message-ID: <147077.rc827841608@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r827841608
X-GitHub-Login: roberth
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

`showOption` looks hackier, but shouldn't these functions behave the same?
