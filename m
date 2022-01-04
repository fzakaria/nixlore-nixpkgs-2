From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 21:13:26 +0000
Message-ID: <153211.rc778392360@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc778366568@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc778366568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778392360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -18,6 +18,9 @@
>      in
>      {
>        lib = lib.extend (final: prev: {
> +
> +        nixos = import ./nixos/lib { inherit final; };

Thanks so much! I missed this in my manual testing. I used `...` for forward compatibility, but this is a price to pay. Hmm...
