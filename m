From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: take care not to pull in module sources as runtime deps
Date: Tue, 24 May 2022 12:37:59 +0000
Message-ID: <173721.rc880450208@nixpkgs.nixlore.dev>
In-Reply-To: <173721.rc878838384@nixpkgs.nixlore.dev>
References: <173721@nixpkgs.nixlore.dev> <173721.rc878838384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173721#discussion_r880450208
X-GitHub-Login: ajs124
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

We could also try patching it out there then, instead of using `remove-references-to`, which removes it from the the whole binary. Although I'm fine with just going ahead with this and if it does turn out that there is some module that needs a file from its src during runtime, we can still revert and implement that.
