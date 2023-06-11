From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pretalx: init at 2.3.2
Date: Sun, 11 Jun 2023 20:01:38 +0000
Message-ID: <231684.rc1225914752@nixpkgs.nixlore.dev>
In-Reply-To: <231684.rc1199051221@nixpkgs.nixlore.dev>
References: <231684@nixpkgs.nixlore.dev> <231684.rc1199051221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231684#discussion_r1225914752
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pretalx/default.nix b/pkgs/servers/web-apps/pretalx/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    pytest-mock
> +    pytest-xdist
> +    pytestCheckHook
> +    responses
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
> +
> +  disabledTests = [
> +    # Expected to perform X queries or less but Y were done

No idea, and I don't have the energy to track that down. The limit seems arbitrary.
