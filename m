From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 21:53:31 +0000
Message-ID: <104712.rc589775199@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc589664603@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc589664603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589775199
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
> @@ -0,0 +1,26 @@
> [...]
> +, wfuzz
> +}:
> +
> +let
> +  shared = "wfuzz";
> +
> +in stdenv.mkDerivation rec {
> +  pname = "wfuzz";

It might be appropriate if this would be just a separate output from `wfuzz`, but this depends on the size of the wordlist (I'm not sure what's an appropriate cutoff point; the list seems to have a size of around ~1,2MiB).
