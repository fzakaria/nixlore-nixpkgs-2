From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 28 Jun 2020 16:48:31 +0000
Message-ID: <91724.rc446672460@nixpkgs.nixlore.dev>
In-Reply-To: <91724.rc446672084@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.rc446672084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r446672460
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -75,6 +83,88 @@ let
> [...]
> +          phases = [ "buildPhase" ];
> +
> +          extid = "${a.sha256}@${a.name}";
> +
> +          buildInputs = [ zip unzip jq ];
> +
> +          buildPhase = ''
> +            UUID="${extid}"

We can't generate it dynamically because the name has to be statically present to whitelist it in line 142
