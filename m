From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 10 Feb 2021 21:51:02 +0000
Message-ID: <109561.rc574102737@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc563367700@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc563367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574102737
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,171 @@
> [...]
> +        };
> +        options.client_api = {
> +          registration_disabled = lib.mkOption {
> +            type = lib.types.bool;
> +            default = true;
> +            description = ''
> +              Whether to disable user registration to the server
> +              without the shared secret.

How about using environmental variables and `envsubst`? That should handle most escaping issues, apart from maybe YAML's literals, which you could handle with `jq` since YAML is a superset of JSON.

I haven't tested this, but maybe something like this?

```
settings.client_api.registration_shared_secret = "$REGISTRATION_SHARED_SECRET";
```
```
REGISTRATION_SHARED_SECRET="$(cat "$secret_path" | jq -aR . )"
envsubst -i "$input_config"  -o "$output_config"
```

You can see an example of this in commit https://github.com/NixOS/nixpkgs/commit/533560de5ba1d245a150433de9f4212721443379.
