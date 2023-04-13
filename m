From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix CVE-2023-28446
Date: Thu, 13 Apr 2023 13:44:14 +0000
Message-ID: <225898.rc1165544838@nixpkgs.nixlore.dev>
In-Reply-To: <225898.patch.545a87038635@nixpkgs.nixlore.dev>
References: <225898@nixpkgs.nixlore.dev> <225898.patch.545a87038635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225898#discussion_r1165544838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -25,7 +25,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      sha256 = "sha256-Rkzr5Y50Z2A+TeWCrrC6GUvu8/x6IgDxvd8D6mKbIGE=";
>    };
> -  cargoSha256 = "sha256-n2K0CghobLri69oMrs8nCNSwq/5eH3YlzLtC9JRriQ8=";
> +  cargoSha256 = "sha256-D6YjBMUBlfSkPcNDSAln0coADFFCMf8ukO7kAbuZp+g=";
> +
> +  cargoPatches = [
> +    # resolved in 1.31.2
> +    ./CVE-2023-28446_escape_control_chars_backport.patch

Can you link the upstream commit? I couldn't find it.
