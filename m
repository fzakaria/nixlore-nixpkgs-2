From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Mon, 06 Feb 2023 00:01:59 +0000
Message-ID: <207050.c1418303641@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1418303641
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done some more digging on this, it seems more difficult than I initially thought.  
From what I know, `%t` cannot simply be used with system services since it always evaluates to `/run` unless `$XDG_RUNTIME_DIR` is set, which it never is when running a systemd service on system level, even when a `serviceConfig.User` is set.  
The variable is usually provided by `pam_systemd` which does not apply here.  

`XDG_RUNTIME_DIR` usually evaluates to `/var/run/$(id -u)`, but we cannot simply set it in the `Environment` section of the service config since that does not evaluate commands.  

We cannot run it with `DynamicUser=yes` either, since it prevents uid mappings, which causes chown to fail inside the container, see https://github.com/containers/podman/issues/12424

We could run it as a proper user service, with lingering, but that falls outside of the domain of nixos and should be done by home manager.  

I am currently digging through this follow-up issue https://github.com/containers/podman/issues/12778 to see if I can get it to run, but it will require some more drastic changes to the nixos module than just adding a script arg for `%t`.
