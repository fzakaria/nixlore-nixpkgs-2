From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 13:19:13 +0000
Message-ID: <118093.rc604889439@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc604807986@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc604807986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r604889439
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -367,6 +367,32 @@ in {
> [...]
> +
> +    extraOptions = mkOption {
> +      type = with types; attrsOf anything;
> +      default = {};
> +      description = ''
> +        Extra options which should be appended to nextcloud's config.php file.
> +      '';
> +      example = {

There does not appear to be anything like `literalExample` in https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L58

~The closest is probably the `defaultText` option, but when I compile the manual using that it puts the whole thing into a code-like text box, suggesting (to me) that it might be a string value. Just using `example` prints the current example value just fine, so I don't think it's necessary to change it.~

Edit: ah, found a function called `literalExample` a bit further down in the same file. It is recommended for functions, and with the set it apparently produces an empty textbox (when passing it to `example`, which I guess is how it is supposed to be used, but it doesn't say).
