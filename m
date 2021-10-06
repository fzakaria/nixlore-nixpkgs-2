From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Wed, 06 Oct 2021 21:12:02 +0000
Message-ID: <139948.rc723679449@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718767648@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718767648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r723679449
X-GitHub-Login: cleeyv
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

With https://github.com/jitsi/jibri/issues/441 resolved I was able to confirm that https://github.com/NixOS/nixpkgs/pull/139948/commits/fc731a88a5e7eba7ee7c62087de11502daf020e6 works as expected.
