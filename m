From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Mon, 11 Jul 2022 19:30:28 +0000
Message-ID: <168879.rc918281051@nixpkgs.nixlore.dev>
In-Reply-To: <168879.rc917963052@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.rc917963052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r918281051
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
> @@ -0,0 +1,74 @@
> [...]
> +          print("Done!  dbus-org.freedesktop.secrets should now be active.")
> +        '')
> +        pkgs.pass
> +      ];
> +
> +      programs.gnupg = {
> +        agent.enable = true;
> +        agent.pinentryFlavor = "gtk2";

Actually, this should not even be specifying a graphical pinentry, since this test does not start a graphical environment.
