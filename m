From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/nomad: enforce specific data_dir semantics
Date: Tue, 19 Jan 2021 12:15:26 +0000
Message-ID: <109768.rc560134281@nixpkgs.nixlore.dev>
In-Reply-To: <109768.rc559808019@nixpkgs.nixlore.dev>
References: <109768@nixpkgs.nixlore.dev> <109768.rc559808019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109768#discussion_r560134281
X-GitHub-Login: cpcloud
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

Thanks. Yeah, I realize it isn't markdown :sweat_smile:, I wrote this with the intent of doing the mapping after the fact because I find the current format hard to self-review.
