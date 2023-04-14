From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 16:54:30 +0000
Message-ID: <201027.rc1167076040@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.ae0aff848fce@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.ae0aff848fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167076040
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/engine-artifacts/default.nix b/pkgs/development/compilers/flutter/engine-artifacts/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +        url = "https://storage.googleapis.com/flutter_infra_release/flutter/${engineVersion}${lib.optionalString (platform != null) "/${artifactDirectory}"}/${archive}";
> +        stripRoot = false;
> +        hash = (if artifactDirectory == null then hashes else hashes.${artifactDirectory}).${archive};
> +      };
> +
> +      nativeBuildInputs = [ autoPatchelfHook ];
> +
> +      installPhase = "cp -r . $out";

Doesn't fetchzip do the same by default?
