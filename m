From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Thu, 24 Apr 2025 00:02:05 +0000
Message-ID: <154610.rc2057071836@nixpkgs.nixlore.dev>
In-Reply-To: <154610.rc1775407467@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.rc1775407467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r2057071836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -137,6 +188,18 @@ in {
> [...]
> +    # TODO: also install shell completions, maybe man pages, etc.
> +    environment.systemPackages = [
> +      (pkgs.runCommandLocal "knot-resolver-cmds"
> +        { buildInputs = [ pkgs.makeWrapper ]; }
> +        # Wrapping, as config might've changed the location of the management socket.
> +        ''
> +          makeWrapper '${manager}/bin/kresctl' "$out/bin/kresctl" \
> +            --add-flags --config=${json}

In my experience this always caused some unnecessary rebuilds and made it pretty hard to adhoc testing by replacing the symlink in /etc/ with a temporary file and quickly getting things back working.

Also I sometimes was wondering where the config was coming from despite me not supplying one.
