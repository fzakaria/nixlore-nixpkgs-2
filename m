From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sun, 09 Jan 2022 10:32:33 +0000
Message-ID: <153987.rc780762964@nixpkgs.nixlore.dev>
In-Reply-To: <153987.rc780676613@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.rc780676613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780762964
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,79 @@
> [...]
> +        mtrFlags = mkOption {
> +          type = with types; listOf str;
> +          default = [];
> +          example = ["-G1"];
> +          description = "Additional flags to pass to MTR.";
> +        };
> +
> +        package = mkOption {

Is there any harm in leaving them? Is your concern simply more options than necessary?

My reasoning was that this way I can easily change the version used, but I didn't consider the overlay option. I'm fine with removing them.
