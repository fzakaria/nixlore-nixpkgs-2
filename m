From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 06:27:09 +0000
Message-ID: <109561.rc574272907@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.ff43bbe53e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574272907
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,208 @@
> [...]
> +          <programlisting>
> +            # content of the environment file
> +            REGISTRATION_SHARED_SECRET=verysecretpassword
> +          </programlisting>
> +          Note that this file needs to be available on the host on which
> +          <literal>dendrite</literal> is running.
> +      '';
> +    };

I think if you want to go with the generic environmental secrets file approach, you should call it something else, not `registrationSecretFile` which is specific for `registration_shared_secret`.

Though in that case, I would prefer that `settings.client_api.registration_shared_secret` is manually set to `$REGISTRATION_SHARED_SECRET`, because it makes it much clearer how all of this works. Also it's much safer as nothing is set to `""` when environmental variables are omitted (which will eventually happen if more secret configuration options are added in the same way as they are now).

So basically I would rename this to `environmentFile` and make variable substitution explicit, exactly like murmur does it in commit https://github.com/NixOS/nixpkgs/commit/533560de5ba1d245a150433de9f4212721443379.
