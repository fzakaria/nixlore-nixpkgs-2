From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Wed, 15 Sep 2021 06:52:55 +0000
Message-ID: <137186.rc708890207@nixpkgs.nixlore.dev>
In-Reply-To: <137186.rc707790815@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.rc707790815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r708890207
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rev = "${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-iFLJqUnz4m9/JTSaJSUugzY5KkiKtH0sMYY4ALm2Ebk=";
> +  };
> +
> +  patchedPackageJSON = runCommand "package.json" { } ''
> +    ${jq}/bin/jq '.version = "${version}"' ${src}/package.json > $out
> +  '';

upstream now includes their version, we can probably make an update on an unstable version to include this patch. (I believe there were a couple of other updates since the last version).
It would only be temporary of course until they release a new version.
