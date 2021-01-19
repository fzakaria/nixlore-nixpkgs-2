From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Tue, 19 Jan 2021 01:11:31 +0000
Message-ID: <109768.rc559856677@nixpkgs.nixlore.dev>
In-Reply-To: <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.patch.c7c3b9e4ae13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r559856677
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -52,12 +52,24 @@ in
> [...]
>            for supported values.
> +
> +          Notes about `data_dir`:
> +
> +          If `data_dir` is set to a value other than the default value of
> +          `"/var/lib/nomad"` it is the Nomad cluster manager's responsibility
> +          to make sure that this directory exist and has the appropriate
> +          permissions. One way to do this is with the `ExecStartPre` feature of

You probably shouldn't suggest that because the code in `ExecStartPre` lacks privileges to `mkdir` anything the user might want. `systemd.tmpfiles.rules` might be a better suggestion. But then again... if the user is deviating from the default it is likely because they have some sort of special setup, like a different partition, etc... and would make the directory themselves.
