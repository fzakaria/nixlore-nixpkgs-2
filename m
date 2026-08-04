From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 04 Aug 2026 18:34:45 +0000
Message-ID: <225601.rc3715207518@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3715207518
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> +    - Buildtime
> +      - User calls `mkSecret` for every value expected to be substituted at runtime
> +      - credential.finalize recursively traverses configuration inserting placeholder values like "@<id>@"
> +    - Runtime
> +      - Systemd ensures that given path exists (`RequiresMountsFor` and `AssertPathExists`)
> +      - Systemd reads value of each credential to `$CREDENTIALS_DIRECTORY/<id>`
> +      - loadCredentialsScript copies config files from /nix/store to /tmp and finally substitutes credentials
> +  */

I do appreciate arbitrary secrets being properly taken care of. It is a bit unfortunate that we don't yet have secret injection solved for all formats - it's in the works. That being said, using `config` to expose related functions creates a bit bad user experience for the users of the module.

Keycloak is another service that has solved arbitrary secrets despite their config format also not having a `utils.genJqSecretsReplacement` equivalent. They do it by allowing a `._secret` attribute on any freeform option, and using `lib.filterAttrsRecursive` + `lib.collect` to overwrite secrets and inject them in `ExecStartPre`.

https://github.com/NixOS/nixpkgs/blob/2e17c51b73f42f2a9d120135e962180445126128/nixos/modules/services/web-apps/keycloak.nix#L485-L512

https://github.com/NixOS/nixpkgs/blob/2e17c51b73f42f2a9d120135e962180445126128/nixos/modules/services/web-apps/keycloak.nix#L732-L736

https://github.com/NixOS/nixpkgs/blob/2e17c51b73f42f2a9d120135e962180445126128/nixos/modules/services/web-apps/keycloak.nix#L781-L783

`_secrets` is slowly becoming a relatively common pattern. Would you mind changing over to this? I think the only changes required would be renaming `_credentialFilePath` to `_secret`, removing the `config` function, and documenting `_secret` usage in the `description` for `settings` (and preferably also `example`).

You should probably keep using `credSubstituteRec` and `credCollectRec` as list-supporting variants of `filterAttrsRecursive` and `collect` since lib doesn't have any such functions at the moment AFAIK.
