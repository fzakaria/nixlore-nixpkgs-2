From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 27 Mar 2022 13:50:28 +0000
Message-ID: <165883.rc835910807@nixpkgs.nixlore.dev>
In-Reply-To: <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev> <165883.patch.e4c93fb04c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#discussion_r835910807
X-GitHub-Login: pennae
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

```suggestion
        type = types.lines;
```
if it really has to be stringy. would be nicer if this was an RFC 42 `settings` attrset instead, but not sure how this would look. the config format doesn't feel very amenable to being represented like that :/
