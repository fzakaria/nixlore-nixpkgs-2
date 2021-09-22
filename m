From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 14:56:43 +0000
Message-ID: <138080.rc714031018@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713897455@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713897455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r714031018
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/yallback/default.nix b/pkgs/development/tools/analysis/yallback/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  installPhase = ''
> +    install -Dv yallback $out/bin/yallback
> +    wrapProgram $out/bin/yallback --prefix PATH : ${lib.makeBinPath [ coreutils ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Callbacks for YARA rule matches";
> +    homepage = https://github.com/abathur/yallback;

I included this in the force-push as well.
