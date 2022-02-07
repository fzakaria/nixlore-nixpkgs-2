From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 07 Feb 2022 21:01:49 +0000
Message-ID: <119942.rc801055011@nixpkgs.nixlore.dev>
In-Reply-To: <119942.rc790890065@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.rc790890065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r801055011
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,16 +1,17 @@
> [...]
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "hello";
>    version = "2.10";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/hello/${pname}-${version}.tar.gz";
> +    url = "mirror://gnu/hello/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

I disagree with this suggested change. If I'm overriding the package I should have some means of giving it a different name (so I can visually distinguish it) without breaking the `src` attribute. With the code as written, I can provide a `name` attr and leave `pname` alone. This is admittedly slightly odd, but it would work. Alternatively the package could just hardcode the name `hello` in the URL, like it does in the directory name, and that would leave both `name` and `pname` free for use.
