From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Tue, 03 Oct 2023 19:05:43 +0000
Message-ID: <256638.rc1344592917@nixpkgs.nixlore.dev>
In-Reply-To: <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev> <256638.patch.ac41784783be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1344592917
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -2,40 +2,47 @@
> [...]
> -  extraMeta = {
> -    branch = "master";
> -    broken = stdenv.isAarch64;
> -    maintainers = with lib.maintainers; [ davidak Madouura pedrohlc raitobezarius ];
> -  };
> +  argsOverride = {
> +    version = "${kernel.version}${localversion}";
> +    modDirVersion = "${kernel.version}${localversion}";

modDirversion must be of this format `\d+\.\d+\.\d+` you cannot put strings in it.
