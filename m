From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Thu, 21 Jan 2021 04:25:16 +0000
Message-ID: <109711.rc561594109@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.951f41fd41bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r561594109
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -0,0 +1,352 @@
> [...]
> +    enable = mkEnableOption ''
> +      Enable BookStack.
> +      The default admin details are "admin@admin.com" with a password of "password". You should change these details immediately after logging in for the first time.
> +      This will also enable <option>services.phpfpm</option> and <option>services.nginx</option>.
> +      Local artisan commands are run by using the command <literal>bookstack</literal>, e.g. `bookstack cache:clear`.
> +    '';
> +
> +    package = mkOption {

Does this option add more value or confusion? If we provide a `dataDir` option and a `package` option this is redundant.

Is it easy enough to use a different version of the package via overlays?
