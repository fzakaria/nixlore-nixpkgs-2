From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Tue, 14 Sep 2021 05:52:08 +0000
Message-ID: <137186.rc707931910@nixpkgs.nixlore.dev>
In-Reply-To: <137186.rc707790815@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.rc707790815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r707931910
X-GitHub-Login: jonringer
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

problem with that is that the packageJSON just takes the path from the src without patches applied.
