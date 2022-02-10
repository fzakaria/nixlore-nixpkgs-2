From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 10 Feb 2022 19:46:43 +0000
Message-ID: <139075.rc804049538@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r804049538
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -579,44 +669,49 @@ in
> [...]
> +          (machine:
> +            (concatStringsSep " " [
> +              "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"
> +              (if machine.system != null then machine.system else if machine.systems != [ ] then concatStringsSep "," machine.systems else "-")
> +              (if machine.sshKey != null then machine.sshKey else "-")
> +              (toString machine.maxJobs)
> +              (toString machine.speedFactor)
> +              (concatStringsSep "," machine.supportedFeatures)

see #159014
