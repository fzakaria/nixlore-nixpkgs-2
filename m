From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Fri, 17 Sep 2021 20:08:30 +0000
Message-ID: <137601.rc711322368@nixpkgs.nixlore.dev>
In-Reply-To: <137601.rc710823562@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.rc710823562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r711322368
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/etc-files.section.md b/doc/builders/packages/etc-files.section.md
> @@ -0,0 +1,18 @@
> [...]
> +This can cause some non-reproducibility for some code if they rely on these files being present.
> +
> +The simplest way to add these files to your dependency closure is by exporting the `NIX_ETC_PROTOCOLS` or `NIX_ETC_SERVICES` environment variable pointing it to the [iana-etc](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.iana-etc.x86_64-linux) package.
> +
> +```nix
> +mkShell {
> +    name = "exmaple";
> +    NIX_ETC_PROTOCOLS = "${pkgs.iana-etc}/etc/protocols";

done!
