From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 06:43:37 +0000
Message-ID: <93659.rc459877620@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc459857141@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc459857141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459877620
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,253 @@
> [...]
> +    lib.concatMapStrings (s: if lib.isList s then "-" else s)
> +    (split "[^a-zA-Z0-9_.\\-]+" name);
> +in
> +{
> +options.security.gnupg = {
> +  store = lib.mkOption {
> +    type = types.path;
> +    default = lib.maybeEnv "PASSWORD_STORE_DIR" ".password-store";

Thanks. I've fixed as you've suggested and just mentioned in the `description` that `getEnv "PASSWORD_STORE_DIR"` is a possible setting.
