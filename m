From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyload-ng: init at 0.5.0b3.dev72
Date: Sat, 08 Jul 2023 22:59:21 +0000
Message-ID: <242260.rc1257383646@nixpkgs.nixlore.dev>
In-Reply-To: <242260.patch.1b2023cec0d2@nixpkgs.nixlore.dev>
References: <242260@nixpkgs.nixlore.dev> <242260.patch.1b2023cec0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242260#discussion_r1257383646
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # relax version bounds
> +    sed -i 's/\([A-z0-9]*\)~=.*$/\1/' setup.cfg
> +    # not sure what Flask-Session2 is but flask-session works just fine
> +    sed -i '/Flask-Session2/d' setup.cfg
> +  '';
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    setuptools

Please put this list in ascii-betical ordering.
