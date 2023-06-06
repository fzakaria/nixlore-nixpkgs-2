From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:31:50 +0000
Message-ID: <224479.rc1220055832@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220055832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,37 @@ builders-use-substitutes = true
> [...]
> +
> +The `darwin.builder` bootstrapper runs a NixOS module with sensible defaults for
> +two settings:
> +
> +- `services.macos-builder.diskSize` &mdash; The disk space used by the VM in MB,
> +  with a default of 20 \* 1024 (20 GB).
> +- `services.macos-builder.memorySize` &mdash; The memory used by the VM in MB,
> +  with a default of 3 \* 1024 (3 GB).

```suggestion
- `virtualisation.diskSize` &mdash; The disk space used by the VM in MB,
  with a default of 20 \* 1024 (20 GB).
- `virtualisation.memorySize` &mdash; The memory used by the VM in MB,
  with a default of 3 \* 1024 (3 GB).
```

Also, define these defaults using `mkDefault` or similar in the profile.
