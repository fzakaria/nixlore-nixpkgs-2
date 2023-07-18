From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Tue, 18 Jul 2023 17:08:55 +0000
Message-ID: <244152.rc1267080772@nixpkgs.nixlore.dev>
In-Reply-To: <244152.r1535534298@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev> <244152.r1535534298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#discussion_r1267080772
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-app/default.nix b/pkgs/build-support/make-darwin-app/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version,
> +  /** a nix path or derivation to be used as mkDerivation.src */
> +  src,
> +  /** is src a .dmg .
> +    * These contain multiple folders after extraction
> +    * which requires special treatment in the unpackPhase
> +    */
> +  isDmg ? false,

Is there no way to detect this? Maybe always set sourceRoot and then afterwards detect the app is just one level deeper if it's not a dmg?
