From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 14:27:54 +0000
Message-ID: <253113.rc1315011339@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314317928@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314317928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1315011339
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +stdenv.mkDerivation (final: {
> +  pname = "ticktick";
> +  version = "1.0.80";
> +
> +  src = fetchurl {
> +    url = "https://d2atcrkye2ik4e.cloudfront.net/download/linux/linux_deb_x64/${final.pname}-${final.version}-amd64.deb";
> +    sha256 = "1iyxn9rdv6p8d36swqpxb346arblk00yhv9z2qf6i6r2a4sbrbqh";

No, https://nixos.wiki/wiki/Nix_Hash
"If you find a hash that uses colon as a separator (<type>:<hash>), don't use that. This relies on undocumented behavior and is not officially supported."

SRI hashes are a special format. I've tried to use `nix-prefetch-url` on the url too and realized that it just returns a sha256 hash like you used ...
I've also found https://discourse.nixos.org/t/why-does-nix-prefetch-url-not-return-hashes-in-sri-format/18271/4 so I suppose that's the way. Is it really necessary to use SRI hashes with `fetchurl` ?
```
$nix hash to-sri --extra-experimental-features nix-command --type sha256 1iyxn9rdv6p8d36swqpxb346arblk00yhv9z2qf6i6r2a4sbrbqh
sha256-EK+8NFEim2gcFj9t6AGYdGVlyFj9Yq7NaOia3XKy3cc=
```
so what you want is `hash = "sha256-EK+8NFEim2gcFj9t6AGYdGVlyFj9Yq7NaOia3XKy3cc="`
