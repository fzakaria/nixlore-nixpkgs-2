From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 14:16:36 +0000
Message-ID: <91353.rc445592504@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc445552839@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc445552839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r445592504
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs b/nixos/modules/installer/tools/nixos-generate-config/src/lib.rs
> @@ -0,0 +1,124 @@
> [...]
> +    }
> +}
> +
> +fn show_help() -> Result<()> {
> +    let status = try_with!(
> +        Command::new(MAN_EXECUTABLE)
> +            .arg("nixos-generate-config")
> +            .env("MANPATH", NIXOS_MANPAGES)

This would break unit tests and adds minor impurities to `nixos-generate-config`. Are you sure about that, given that it should generate any conflict? https://github.com/NixOS/nixpkgs/pull/91353#discussion_r445590395
