From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Thu, 07 Oct 2021 02:55:43 +0000
Message-ID: <139948.rc723809816@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718769702@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718769702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r723809816
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -129,6 +133,16 @@ in
>        '';
>      };
>  
> +    jibri.enable = mkOption {
> +      type = bool;
> +      default = false;
> +      description = ''
> +        Whether to enable a Jibri instance and configure it to connect to Prosody.

I edited the description to say that using the `services.jibri` options directly is not very supported other than `services.jibri.finalizeScript`.

I also added a similar warning in the description of `services.jibri.enable`, recommending use of `services.jitsi-meet.jibri.enable` instead. I'm open to ideas for something better for this than just warnings in the docs, also.
