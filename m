From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add -D flag to prevent forking into a separate process
Date: Sat, 05 Jun 2021 18:59:56 +0000
Message-ID: <122844.rc646024333@nixpkgs.nixlore.dev>
In-Reply-To: <122844.rc634687108@nixpkgs.nixlore.dev>
References: <122844@nixpkgs.nixlore.dev> <122844.rc634687108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122844#discussion_r646024333
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -432,6 +432,7 @@ in
>                { ExecStart =
>                    (optionalString cfg.startWhenNeeded "-") +
>                    "${cfgc.package}/bin/sshd " + (optionalString cfg.startWhenNeeded "-i ") +
> +                  "-D " +  # don't detach into a daemon process

I thought non-forking services required a different systemd service type option, and I see no change here? Is sshd written so that it signals to systemd when it's ready? Or didn't that work properly when it was forking either?
