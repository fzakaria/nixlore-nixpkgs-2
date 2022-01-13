From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergochat: init at 2.9.1 (+ module/test)
Date: Thu, 13 Jan 2022 01:32:58 +0000
Message-ID: <154805.rc783564611@nixpkgs.nixlore.dev>
In-Reply-To: <154805.patch.eaf8890a6c66@nixpkgs.nixlore.dev>
References: <154805@nixpkgs.nixlore.dev> <154805.patch.eaf8890a6c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154805#discussion_r783564611
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ergochat.nix b/nixos/modules/services/networking/ergochat.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    environment.etc."ergo.yaml".source = configFile;
> +    services.ergochat.settings =
> +      lib.mapAttrsRecursive (_: lib.mkDefault) options.services.ergochat.settings.default;
> +    systemd.services.ergochat = {
> +      description = "Ergo IRC daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      # reload currently not working as expected

Can this comment explain the actual problem so future maintainers don't have to figure it out? Alternatively the comment can be dropped altogether.
