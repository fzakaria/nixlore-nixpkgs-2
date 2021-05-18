From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add -D flag to prevent forking into a separate process
Date: Tue, 18 May 2021 19:28:02 +0000
Message-ID: <122844.rc634687108@nixpkgs.nixlore.dev>
In-Reply-To: <122844.patch.4eada78005a9@nixpkgs.nixlore.dev>
References: <122844@nixpkgs.nixlore.dev> <122844.patch.4eada78005a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122844#discussion_r634687108
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -432,6 +432,7 @@ in
>                { ExecStart =
>                    (optionalString cfg.startWhenNeeded "-") +
>                    "${cfgc.package}/bin/sshd " + (optionalString cfg.startWhenNeeded "-i ") +
> +                  "-D " +  # don't detach into a daemon process

I guess this is fine? https://github.com/archlinux/svntogit-packages/blob/af122946eba43779c5570e35c70c328fab69f5ee/trunk/sshd.service#L8
