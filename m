From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: take care not to pull in module sources as runtime deps
Date: Tue, 24 May 2022 09:11:59 +0000
Message-ID: <173721.rc880261504@nixpkgs.nixlore.dev>
In-Reply-To: <173721.rc878838384@nixpkgs.nixlore.dev>
References: <173721@nixpkgs.nixlore.dev> <173721.rc878838384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173721#discussion_r880261504
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -158,9 +158,14 @@ stdenv.mkDerivation {
> [...]
> -  '';
> +  nativeBuildInputs = [ removeReferencesTo ];
> +
> +  disallowedReferences = map (m: m.src) modules;
> +
> +  postInstall =
> +    let
> +      noSourceRefs = lib.concatMapStrings (m: "remove-references-to -t ${m.src} $out/sbin/nginx\n") modules;

> You could not `let` this, but just use the `lib.concatMapStrings […]` directly. That's up to your preference though.

I like having small, named building blocks. 

> One more and hopefully last real question: Is there any chance that any module (we have in nixpkgs) actually depends on this? As in, needs access to its `.src` store-path?

Sure that's possible. But because of the structure forced on nginx modules (they all have a `config` file in their root folder which fills in some variables and gets interpreted by the main nginx build script, I think it's unlikely. As in "if it works for some modules, it'll probably work for all". I built nginx with a few random modules and the only mention of the of the  `src` store path was indeed in the configure line.
