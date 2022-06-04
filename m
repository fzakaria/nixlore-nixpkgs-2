From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Treewide: change to SRI hashes
Date: Sat, 04 Jun 2022 01:23:09 +0000
Message-ID: <176029.rc889430359@nixpkgs.nixlore.dev>
In-Reply-To: <176029.rc888667888@nixpkgs.nixlore.dev>
References: <176029@nixpkgs.nixlore.dev> <176029.rc888667888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176029#discussion_r889430359
X-GitHub-Login: AndersonTorres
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

How? The `nix` standalone tool uses SRI, indeed the command `nix hash to-sri` can be employed to convert them.

Also, the format with `<algo>:<hash>` is being discouraged anyway.
