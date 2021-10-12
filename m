From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Tue, 12 Oct 2021 20:04:53 +0000
Message-ID: <139948.rc727458834@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718767648@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718767648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r727458834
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

I made a new version of this commit https://github.com/NixOS/nixpkgs/pull/139948/commits/8a863960938a83e0533c964dd2b6af3364622561 with an example for the finalizeScript option that uses rclone to copy the recording videos to a remote cloud storage, which can be anything on the long list of remotes [supported by rclone](https://rclone.org/docs/). I tested it with WebDAV to NextCloud, but any other remote can be setup by running `rclone config` as the jibri user.
