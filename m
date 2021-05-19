From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Wed, 19 May 2021 09:05:20 +0000
Message-ID: <109407.rc635051809@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#discussion_r635051809
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -389,4 +389,17 @@ rec {
> [...]
> +     Example:
> +       optionalBroken true "message"
> +       => "message"
> +       optionalBroken false "message"
> +       => false
> +  */
> +  optionalBroken = cond: because:
> +    if cond then because else false;

lets use optionalString instead
