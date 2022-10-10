From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-scheduler: init at 2.0.1
Date: Mon, 10 Oct 2022 20:46:57 +0000
Message-ID: <195082.rc991629025@nixpkgs.nixlore.dev>
In-Reply-To: <195082.r1136514900@nixpkgs.nixlore.dev>
References: <195082@nixpkgs.nixlore.dev> <195082.r1136514900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195082#discussion_r991629025
X-GitHub-Login: infinisil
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

I don't think adding this kind of code to nixpkgs is a good idea. While it's neat that it works at all, Nix isn't meant for writing parsers and serializers. The code here is near impossible to maintain and comes with no tests. Furthermore it seems awful to use, since you need to know about all the RON specific Nix functions in addition to RON itself to create a valid configuration file.
