From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Mon, 18 Jan 2021 21:49:10 +0000
Message-ID: <109768.rc559808019@nixpkgs.nixlore.dev>
In-Reply-To: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r559808019
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -52,12 +52,25 @@ in
> [...]
> +          `"/var/lib/nomad"` it is the Nomad cluster manager's responsibility
> +          to make sure that this directory exists and has the appropriate
> +          permissions. One way to ensure this is the case to create the
> +          directory and adjust its permissions as needed using the
> +          `ExecStartPre` feature of systemd.
> +
> +          Additionally, if `dropPrivileges` is `true` then `data_dir`
> +          **cannot** be customized.  Setting `dropPrivileges` to `true` enables

This isn't markdown, you need `<emphasis>cannot</emphasis>` I think?
