From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Sat, 18 Jun 2022 22:36:47 +0000
Message-ID: <150771.rc901022732@nixpkgs.nixlore.dev>
In-Reply-To: <150771.patch.b2041b00c405@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.patch.b2041b00c405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r901022732
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleirc.nix b/nixos/modules/services/networking/teleirc.nix
> @@ -0,0 +1,127 @@
> [...]
> +      RestrictNamespaces = true;
> +      RestrictRealtime = true;
> +      RestrictSUIDSGID = true;
> +      SystemCallArchitectures = "native";
> +      SystemCallFilter = [ "@system-service" ];
> +      UMask = "0077";
> +    } // optionalAttrs (values.secretsFile != null) {
> +      EnvironmentFile = values.secretsFile;

The contents of `Environment` and `EnvironmentFile` are [exposed via `dbus`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=), so `EnvironmentFile` is not safe to use for secrets. NixOS has taken the pragmatic stance that exposed via `dbus` is less terrible than exposed via `/nix/store` because we didn't have [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH).

NixOS `22.05` is out and `systemd` has had `LoadCredential` for a while now. I wonder if it is time to revisit our code and bring things up to an acceptable security standard?
