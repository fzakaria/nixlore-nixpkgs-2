From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Fri, 09 Sep 2022 15:55:07 +0000
Message-ID: <182336.rc967230526@nixpkgs.nixlore.dev>
In-Reply-To: <182336.rc928099329@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.rc928099329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r967230526
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ blast tcsh ];
> +
> +  postPatch = ''
> +    substituteInPlace ./BLAST+/runpsipredplus \
> +      --replace "uniref90filt" "${dbPath}" \
> +      --replace "/usr/local/bin" "${blast}/bin" \
> +      --replace "../bin" "$out/bin" \
> +      --replace "../data" "$out/data"

I fixed it, thanks!
