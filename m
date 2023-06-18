From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 12:57:00 +0000
Message-ID: <238331.rc1233277119@nixpkgs.nixlore.dev>
In-Reply-To: <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev> <238331.patch.e9423565388e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#discussion_r1233277119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -1,7 +1,40 @@
> [...]
> +       smbdSupport = false;
> +       seccompSupport = false;
> +       enableDocs = false;
> +       hostCpuTargets = [ "${platform.qemuArch}-linux-user" ];
> +     };
> +     wine = (pkgs.winePackagesFor "wine${toString platform.parsed.cpu.bits}").minimal;
> +   in
> +     if platform.parsed.kernel.name == pkgs.stdenv.hostPlatform.parsed.kernel.name &&

Unerlated to this PR, but seems this line has become redundant.
