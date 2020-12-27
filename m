From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 12:56:31 +0000
Message-ID: <107654.rc549110285@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549110285
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +        File containing variables to be passed to the matrix-registration service,
> +        in which secret tokens can be specified securely by defining values for
> +        <literal>REGISTRATION_SHARED_SECRET</literal>,
> +        <literal>ADMIN_SECRET</literal>
> +      '';
> +    };
> +
> +    serviceDependencies = mkOption {

I don't think we should have this option. We should infer as much as we can from existing configuration and set reasonable defaults. If the user has advanced needs they can set `after` and `wants` themselves. At what point do we draw the line in creating options that merely duplicate other options, and are only useful when the user is doing something fairly custom.

That is my opinion at least 🤷‍♂️
