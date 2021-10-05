From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Tue, 05 Oct 2021 04:45:00 +0000
Message-ID: <139948.rc721883747@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718767648@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718767648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r721883747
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

Thanks for your feedback! I'm working on an [option](https://github.com/cleeyv/nixpkgs/commit/b44c85ddff8a57890a9c63baab09398b03921adb) for the module to allow for configuring a finalize script, using the [example script](https://github.com/jitsi/jibri/blob/master/resources/finalize_recording.sh) from the jibri repo as a default. While trying to test this, I discovered a bug in this module's jibri instance that I've been stuck trying to figure out: https://github.com/jitsi/jibri/issues/441 Did you notice anything like this when using jibri for nixcon last year? I've considered trying to run an instance from your nixpkgs fork in nixcon-video-infra to compare to what I'm seeing in the updated version, but I haven't tried it yet.
