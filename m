From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add -D flag to prevent forking into a separate process
Date: Mon, 28 Jun 2021 08:37:28 +0000
Message-ID: <122844.rc659589517@nixpkgs.nixlore.dev>
In-Reply-To: <122844.rc634687108@nixpkgs.nixlore.dev>
References: <122844@nixpkgs.nixlore.dev> <122844.rc634687108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122844#discussion_r659589517
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -432,6 +432,7 @@ in
>                { ExecStart =
>                    (optionalString cfg.startWhenNeeded "-") +
>                    "${cfgc.package}/bin/sshd " + (optionalString cfg.startWhenNeeded "-i ") +
> +                  "-D " +  # don't detach into a daemon process

Yes, -D should be correct with type simple.
