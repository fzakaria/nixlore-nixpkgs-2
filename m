From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Tue, 27 Jan 2026 14:26:53 +0000
Message-ID: <225601.rc2732275746@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r2732275746
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -7,783 +7,565 @@
> [...]
> +    - Runtime
> +      - Systemd ensures that given path exists (`RequiresMountsFor` and `AssertPathExists`)
> +      - Systemd reads value of each credential to `$CREDENTIALS_DIRECTORY/<id>`
> +      - loadCredentialsScript copies config files from /nix/store to /tmp and finally substitutes credentials
> +  */
> +  credential = rec {
> +    attributeName = "_credentialFilePath";
> +    type = types.addCheck types.attrs (hasAttr attributeName) // {

types.addCheck is broken. according to the sourcecode:
```
        :::{.warning}
        This function has some broken behavior see: [#396021](https://github.com/NixOS/nixpkgs/issues/396021)
        Fixing is not trivial, we appreciate any help!
        :::
```
