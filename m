From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Tue, 17 May 2022 13:14:19 +0000
Message-ID: <166813.rc874798322@nixpkgs.nixlore.dev>
In-Reply-To: <166813.rc858128056@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.rc858128056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r874798322
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +      platforms = [ "x86_64-linux" ];
> +    };
> +  };
> +
> +  replay-node = stdenv.mkDerivation rec {
> +    pname = "replay-node";
> +    version = builtins.head
> +      (builtins.match ".*/linux-node-(.*)" metadata.replay-node.url);

Replay releases very regularly (sometimes multiple times a day) and does not really have version numbers, but just builds that consist of day, revision and some additional hash. So I'm using those as "version", and just extracting them from the urls of the "latest" download I got in the `update.sh` script.
