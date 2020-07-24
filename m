From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 24 Jul 2020 05:23:55 +0000
Message-ID: <93659.rc459857141@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r459857141
X-GitHub-Login: Mic92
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

I would not rely on environment variables here. At least not at evaluation time. With flakes
we are trying very hard to get away from impure evaluation as it makes evaluation between different systems harder:

```suggestion
    default =  "/root/.password-store";
```
