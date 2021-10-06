From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Wed, 06 Oct 2021 21:09:10 +0000
Message-ID: <139948.rc723677738@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718769166@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718769166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r723677738
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +      [
> +        "d /var/log/jitsi/jibri 755 jibri"
> +      ];
> +
> +
> +
> +    # Configure Chromium to not show the "Chrome is being controlled by automatic test software" message.
> +    environment.etc."chromium/policies/managed/managed_policies.json".text = builtins.toJSON { CommandLineFlagSecurityWarningsEnabled = false; };

Presumably the scenario in which it would be a security issue is if someone were using chromium (as a gui web browser) on the same machine for something other than jibri and would benefit from seeing the security warnings. However, since jibri needs exclusive use of the display in order to run, I don't think someone could actually use chromium this way at the same time that jibri is running. Do you have a different scenario or considerations in mind?
