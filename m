From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Treewide: change to SRI hashes
Date: Fri, 03 Jun 2022 06:58:29 +0000
Message-ID: <176029.rc888667888@nixpkgs.nixlore.dev>
In-Reply-To: <176029.patch.a78c3a93adc4@nixpkgs.nixlore.dev>
References: <176029@nixpkgs.nixlore.dev> <176029.patch.a78c3a93adc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176029#discussion_r888667888
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pomerium-cli/default.nix b/pkgs/tools/security/pomerium-cli/default.nix
> @@ -9,15 +9,17 @@ let
> [...]
> -  version = pomerium.version;
> +  inherit (pomerium) version;
> +
>    src = fetchFromGitHub {
>      owner = "pomerium";
>      repo = "cli";
>      rev = "v${version}";
> -    hash = "sha256:0230b22xjnpykj8bcdahzzlsvlrd63z2cmg6yb246c5ngjs835q1";

I don't mind you changing this, but bear in mind this is likely to backslide if I update this package since this is still the hash format I get out of the Nix CLI.
