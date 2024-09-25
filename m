From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Wed, 25 Sep 2024 15:09:16 +0000
Message-ID: <154610.rc1775424164@nixpkgs.nixlore.dev>
In-Reply-To: <154610.rc1775407467@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.rc1775407467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1775424164
X-GitHub-Login: vcunat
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

I don't know.  The etc thing is just a symlink to this file.  I thought it better to reference the target directly, but no hard feelings about that.  There are more places like this and a "not required" comment on the etc file (just there for users to inspect right now).
