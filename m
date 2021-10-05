From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Tue, 05 Oct 2021 06:22:39 +0000
Message-ID: <139948.rc721922162@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718767648@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718767648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r721922162
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
> @@ -0,0 +1,334 @@
> [...]
> +        usage-timeout = env.usageTimeout;
> +        trust-all-xmpp-certs = env.disableCertificateVerification;
> +      });
> +    };
> +
> +    recording = {
> +      recordings-directory = "/tmp/recordings";
> +      finalize-script = "/path/to/finalize"; # TODO(puck): replace with actual noop default

I don't believe we had this issue; I suspect there's something else obvious that's missing -- jibri's basically being `^C`'d by another process, and that's all your logs indicate (both error code 130 and the SIGINT point to that)-- try checking the full journal at the moment of finalizing; worst case cross-reference the `si_pid` with an output of `ps` :p
