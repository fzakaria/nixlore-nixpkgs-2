From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 08:27:00 +0000
Message-ID: <109561.rc574317353@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc574272907@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc574272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574317353
X-GitHub-Login: rnhmjoj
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

I like this approach too, I have used in the [searx](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/searx.nix#L66) and it's working great. Having an `environmentFile` that's included in the systemd unit is also useful for other purposes besides settings secrets.
