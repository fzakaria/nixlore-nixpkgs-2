From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 23 Apr 2021 05:15:51 +0000
Message-ID: <101071.rc618942791@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc616653599@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc616653599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r618942791
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,214 @@
> [...]
> +        by not trying to kill unconfined but newly confinable running processes by default,
> +        which can happen because AppArmor can only confine new
> +        or already confined processes of an executable.
> +        This will happen when upgrading to a NixOS revision
> +        introducing an AppArmor profile for the executable of a running process.
> +
> +        Enable <xref linkend="opt-security.apparmor.killUnconfinedConfinables"/>
> +        if you want this service to send a </literal>SIGTERM</literal> to those running processes'';

Thanks!
