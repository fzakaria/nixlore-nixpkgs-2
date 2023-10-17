From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 17 Oct 2023 11:08:36 +0000
Message-ID: <243288.rc1361933189@nixpkgs.nixlore.dev>
In-Reply-To: <243288.r1682028231@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev> <243288.r1682028231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#discussion_r1361933189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-trace/default.nix b/pkgs/tools/misc/otel-trace/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  preBuild = "go generate ./...";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    # Requires raw commit hash because version is picked up from GitCommit[0:7] which produce an out of bounds slice range runtime error.
> +    "-X trace/version.GitCommit=\"1bb1b9a2f55337e8ecc567d13e905e1ed46267c2\""

We could also mock this with 32 e's or so
