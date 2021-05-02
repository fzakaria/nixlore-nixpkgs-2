From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Sun, 02 May 2021 10:11:17 +0000
Message-ID: <108942.rc624668587@nixpkgs.nixlore.dev>
In-Reply-To: <108942.rc587962346@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.rc587962346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r624668587
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    eventlet
> +  ];
> +
> +  doCheck = false; # tcp: protocol not found

Even with [this](https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats#Test_cannot_access_.2Fetc.2Fprotocols.2C_.2Fetc.2Fservices_or_expects_a_special_.2Fetc.2Fpasswd_when_building_in_sandbox) it fails with the same error when importing `eventlet`.
