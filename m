From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-kafka: add mirrormaker options
Date: Mon, 25 Oct 2021 16:03:00 +0000
Message-ID: <142078.rc735747614@nixpkgs.nixlore.dev>
In-Reply-To: <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
References: <142078@nixpkgs.nixlore.dev> <142078.patch.cfe56a722e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142078#discussion_r735747614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka/mirrormaker.nix b/nixos/modules/services/misc/apache-kafka/mirrormaker.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cfg = config.services.apache-kafka.mirrormaker;
> +  mirrormakerOpts = { name, ... }:
> +    {
> +      options = with types; {
> +        package = mkOption { type = package; default = pkgs.apacheKafka; description = "kafka package this instance refers to"; };
> +        topics = mkOption { type = listOf str; description = "topics this mirrormaker instance will mirror"; };
> +        heapOpts = mkOption { type = str; description = "heap options to pass to java"; };
> +        streams = mkOption { type = int; description = "number of consumer threads"; default = 1; };

can you add new lines between options, really hard to read with them all squashed.
