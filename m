From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 12:52:13 +0000
Message-ID: <107654.rc549109826@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549109826
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +            type = types.attrs;
> +            description = "Python logging configuration";
> +            default = {
> +              disable_existing_loggers = false;
> +              version = 1;
> +              root = {
> +                level = "DEBUG";
> +                handlers = [ "console" "file" ];

Do we need 2 loggers? Generally we try to stick to `journald` logging (in this case via `stdout`).
