From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:34:25 +0000
Message-ID: <224479.rc1220058174@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220058174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,37 @@ builders-use-substitutes = true
> [...]
> +
> +- `services.macos-builder.diskSize` &mdash; The disk space used by the VM in MB,
> +  with a default of 20 \* 1024 (20 GB).
> +- `services.macos-builder.memorySize` &mdash; The memory used by the VM in MB,
> +  with a default of 3 \* 1024 (3 GB).
> +
> +To provide different values for these settings, you need to use the builder as a
> +NixOS VM on your own. Here's an example configuration:

fyi
We could expose a function via `passthru` that allows users to add a module easily to `darwin.builder` and get back the package. I'm not convinced that that's an improvement though, because that would make darwin builder configs "special" in the experience of some users, for very little ease of use benefit. Going through general NixOS interfaces avoids that.
