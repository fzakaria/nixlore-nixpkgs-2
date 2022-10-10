From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 22:21:33 +0000
Message-ID: <195082.rc991675258@nixpkgs.nixlore.dev>
In-Reply-To: <195082.rc991629025@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.rc991629025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991675258
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,284 @@
> [...]
> +      else if RON.typeOf o == "tuple" then "${o.__RONTupleType or ""}(${concatStringsSep ", " (map toRON o.elements)})"
> +      else if RON.typeOf o == "struct" then "${o.__RONStructType or ""}(${concatStringsSep ", "
> +        (map (key: "${key}: ${toRON o.${key}}") (filter (n: n != "__RONStructType") (attrNames o)))})"
> +      else if RON.typeOf o == "map" then "{${concatStringsSep ", " (map (m: "${toRON m.key}: ${toRON m.value}") o.mappings)}}"
> +      else throw "Don't know how to serialize \"${RON.typeOf o}\" to RON"
> +    else throw "Don't know how to serialize \"${typeOf o}\" to RON";
> +in {
> +  inherit RON fromRON toRON;

Are you aware of, say, this: https://github.com/talyz/fromElisp/blob/master/default.nix ?
Nix is actually surprisingly handy at parsing -- it being a lazy functional language is enough of a boon and its shortcomings in string processing and matching are not enough of an impediment.

I fear this RON abomination is going to be very common soon, what with all the Rust hype, and in a few years' time `builtins.fromRON` is going to be a thing.

That all said, your points about maintainability and tests are well-taken. I'll redo this PR in a less ambitious way.
