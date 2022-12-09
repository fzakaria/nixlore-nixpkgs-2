From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Fri, 09 Dec 2022 16:08:12 +0000
Message-ID: <203582.rc1044604263@nixpkgs.nixlore.dev>
In-Reply-To: <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev> <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#discussion_r1044604263
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    substituteInPlace main_test.go --replace \
> +      'const minimumPath = `/bin:/usr/bin`' \
> +      'const minimumPath = `'"$PATH"'`'
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/equinix-labs/otel-cli";
> +    description = "a cli tool for otel instrumenting command line work";

https://nixos.org/manual/nixpkgs/stable/#var-meta-description says "Capitalise the first character."

I think a clearer description would be "A command-line tool for sending OpenTelemetry traces" (from the beginning of the project README).
