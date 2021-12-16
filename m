From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Thu, 16 Dec 2021 13:30:52 +0000
Message-ID: <142282.rc770539321@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.f871c0428256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r770539321
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
> @@ -0,0 +1,32 @@
> [...]
> +Environment variables should not contain secret data.
> +The main reason being that environment variables are accessible to unpriviledged users.
> +See [systemd doc](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=) for a more detailed explanation.
> +
> +### Secret management {#sec-systemd-secrets}
> +
> +To pass secret data to a systemd service, systemd has the `LoadCredential` mechanism.
> +By passing a file path to systemd, it will make sure that the file is available to the process under a specific path.

It is probably a good idea to explicitly highlight that any path in the Nix store is world-readable so in order for this secret to be secret it needs to be managed outside of NixOS.
