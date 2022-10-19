From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Wed, 19 Oct 2022 16:43:14 +0000
Message-ID: <191231.rc999708728@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc998704078@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc998704078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r999708728
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,625 @@
> [...]
> +    name = "bslmanager-config";
> +    runtimeInputs = with pkgs; [ coreutils jq ];
> +    text = ''
> +      cd "$RUNTIME_DIRECTORY"
> +      tmp="$(mktemp ManagerSettings.json.XXXXXXXXXX)"
> +      trap 'rm -f "$tmp"' INT TERM HUP EXIT
> +
> +      ${pkgs.jq}/bin/jq '{

You are right.
