From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Mon, 26 Sep 2022 00:51:27 +0000
Message-ID: <176691.rc979488930@nixpkgs.nixlore.dev>
In-Reply-To: <176691.rc979393632@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev> <176691.rc979393632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#discussion_r979488930
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
> @@ -0,0 +1,162 @@
> [...]
> +    description = lib.mdDoc ''
> +      Overrides for the systemd service. Can be used to adjust the sandboxing options.
> +    '';
> +    example = {
> +      ProtectHome = false;
> +    };
> +    default = {};
> +  };

Oh I'm not sure--if there's a generic way that users normally configure systemd services then that sounds good to me.

But if they have to know the `serviceName`, then I don't think that's very ergonomic, since that name is determined internally (e.g. [here](https://github.com/NixOS/nixpkgs/pull/176691/files#diff-88c36c1a5e5041837037c1401c128f2afa999eefdc3c7dfb96ed5fc667eda81eR41)). I wouldn't want users to depend on that implementation detail.

I poked around in `nixos/modules/services` and didn't see any other examples of overriding a `serviceConfig`.
