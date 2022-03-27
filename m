From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 20:27:49 +0000
Message-ID: <165883.rc835958266@nixpkgs.nixlore.dev>
In-Reply-To: <165883.rc835910807@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.rc835910807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835958266
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openconnect.nix b/nixos/modules/services/networking/openconnect.nix
> @@ -0,0 +1,154 @@
> [...]
> +        example = ''
> +          # Set compression mode
> +          compression=stateless
> +
> +          no-http-keepalive
> +          no-dtls
> +        '';
> +        type = types.str;

In my opinion, the problem with the non-key-value pair flags like `--no-dtls` is that while a boolean KV pair is an accurate representation, it might still be confusing for users reading the docs seeing that both non-KV and KV options are KV pairs in the module config. Intuitively, you'd also expect a config option like `deflate = false;` to have an effect on the generated config, but if I understand your reasoning correctly, you are proposing to filter for `true` values and put the corresponding keys into the configfile without the boolean value.
