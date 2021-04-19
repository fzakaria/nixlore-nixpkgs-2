From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos/pam: rework of the entire module
Date: Mon, 19 Apr 2021 01:36:15 +0000
Message-ID: <105319.rc615495295@nixpkgs.nixlore.dev>
In-Reply-To: <105319.patch.e36c614688f9@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev> <105319.patch.e36c614688f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319#discussion_r615495295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam/default.nix b/nixos/modules/security/pam/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +      control = mkOption {
> +        type = utils.pam.controlType;
> +        description = ''
> +          The PAM control for this entry. It can be either on of the
> +          historical basic control keywords, of a set of result-actions pairs.
> +        '';
> +        apply = value: if isString value then value else

Don't use `apply`, it leaks the module implementation to the outside, since `config.the.option`, accessible from all modules, will have this function applied already. This also makes it difficult for other modules to reuse this option's value. In this case parsing would be needed.

You can achieve this with a `let in` binding instead.

Same for all the other uses of `apply`
