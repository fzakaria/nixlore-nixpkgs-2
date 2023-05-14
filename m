From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:08:56 +0000
Message-ID: <186484.rc1193144642@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.4a9aded5d892@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.4a9aded5d892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193144642
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/common.nix b/pkgs/os-specific/serenity/common.nix
> @@ -0,0 +1,29 @@
> [...]
> +      repo = "serenity";
> +      sha256 = "Yb3j/eiGfARLFh1LFySnAFN/Z0xis6erphsLZLyUw9o=";
> +      inherit rev;
> +    };
> +
> +    installPhase = ''
> +      cp -r . $out
> +    '';

Why not just attach the meta to the `fetchFromGitHub` directly?  This extra derivation doesn't seem to do anything.
