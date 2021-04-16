From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmpmail: init at master
Date: Fri, 16 Apr 2021 19:31:14 +0000
Message-ID: <119653.rc615079410@nixpkgs.nixlore.dev>
In-Reply-To: <119653.patch.932a4ce6be42@nixpkgs.nixlore.dev>
References: <119653@nixpkgs.nixlore.dev> <119653.patch.932a4ce6be42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119653#discussion_r615079410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/tmpmail/default.nix b/pkgs/applications/networking/tmpmail/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ w3m curl jq makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/man
> +    install -Dm755 -t $out/bin tmpmail
> +    install -Dm644 tmpmail.1 "$out/share/man/man1/tmpmail.1"

Please use installManPage.
