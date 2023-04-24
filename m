From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:50:39 +0000
Message-ID: <227753.rc1175666759@nixpkgs.nixlore.dev>
In-Reply-To: <227753.rc1175622387@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.rc1175622387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175666759
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  }.${system} or (throw "Unsupported platform for relay: ${system}");
> +in
> +stdenv.mkDerivation {
> +  inherit version;
> +  name = "relay";
> +  extensionName = "relay";
> +
> +  src = builtins.fetchTarball {

`unpackPhase` will automatically unpack `src` when it is an archive.
