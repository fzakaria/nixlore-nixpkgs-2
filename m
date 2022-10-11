From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Tue, 11 Oct 2022 03:29:11 +0000
Message-ID: <195082.rc991781923@nixpkgs.nixlore.dev>
In-Reply-To: <195082.rc991629025@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.rc991629025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991781923
X-GitHub-Login: AndersonTorres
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

> and in a few years' time builtins.fromRON is going to be a thing.

It needs a sanctioned grammar first, and well, Rust is far from being a stable language...
