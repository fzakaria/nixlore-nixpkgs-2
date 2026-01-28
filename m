From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Wed, 28 Jan 2026 18:53:27 +0000
Message-ID: <225601.rc2738057743@nixpkgs.nixlore.dev>
In-Reply-To: <225601.rc2729624385@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.rc2729624385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2738057743
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -48,6 +53,35 @@ let
> [...]
> +      - User calls `mkSecret` for every value expected to be substituted at runtime
> +      - credential.finalize recursively traverses configuration inserting placeholder values like "@<id>@"
> +    - Runtime
> +      - Systemd ensures that given path exists (`RequiresMountsFor` and `AssertPathExists`)
> +      - Systemd reads value of each credential to `$CREDENTIALS_DIRECTORY/<id>`
> +      - loadCredentialsScript copies config files from /nix/store to /tmp and finally substitutes credentials
> +  */
> +  credential = rec {

Done. Btw, I noticed that credentials weren't recognized in inside lists (fixed).
