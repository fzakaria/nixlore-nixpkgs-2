From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Mon, 23 May 2022 07:33:28 +0000
Message-ID: <173949.rc879111542@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc878897075@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc878897075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r879111542
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -754,15 +754,27 @@ rec {
> [...]
> +      isNonZeroEmpty = match "[[:space:]]*" (lib.last strippedInput) == [];
> +      isZeroNonEmpty = head strippedInput != "";
> +      mayBeInt = fromJSON (lib.last strippedInput);
> +    in
> +      if isNonZeroEmpty && isZeroNonEmpty
> +      then 0
> +      else
> +      if isInt mayBeInt

after further consideration I'll probably use your suggested change to the regex with the other changes we've discussed.
