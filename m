From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 12:53:34 +0000
Message-ID: <125350.rc649153725@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r649153725
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    rm typedb_java.patch
> +    rm typedb_wrapper.patch
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    mkdir "$out/server_data"
> +    mkdir "$out/server_log"

This will end up in the package, but shouldn't.
You could test it in a separate derivation instead, via `passthru.tests`.
See https://nixos.org/manual/nixpkgs/stable/#sec-package-tests and https://nixos.org/manual/nixpkgs/stable/#var-meta-tests
