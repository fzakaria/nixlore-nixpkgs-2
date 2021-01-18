From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Mon, 18 Jan 2021 21:47:47 +0000
Message-ID: <109768.rc559807614@nixpkgs.nixlore.dev>
In-Reply-To: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r559807614
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -52,12 +52,25 @@ in
> [...]
> +          Notes about `data_dir`:
> +
> +          If `data_dir` is set to a value other than the default value of
> +          `"/var/lib/nomad"` it is the Nomad cluster manager's responsibility
> +          to make sure that this directory exists and has the appropriate
> +          permissions. One way to ensure this is the case to create the
> +          directory and adjust its permissions as needed using the
> +          `ExecStartPre` feature of systemd.

I think this sentence sounds a bit weird, "One way to ensure this is the case..."?
