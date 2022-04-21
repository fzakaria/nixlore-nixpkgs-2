From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 21:06:23 +0000
Message-ID: <169618.rc855593764@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855593764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,101 @@
> [...]
> +      tar -zxvf $src
> +
> +      mv etc $out
> +      mv usr/* $out
> +
> +      # Modernize socket path.
> +      substituteInPlace "$out/etc/blackfire/agent.dist" \
> +        --replace '/var/run' '/run'

Do you know if this is a thing on MacOS? This was moved in [FHS 3.0](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard#cite_ref-12) but I cannot find any reference to what version Apple implements. **Edit:** It is not according to people on Matrix.
