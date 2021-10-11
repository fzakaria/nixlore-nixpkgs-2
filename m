From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jibri module
Date: Mon, 11 Oct 2021 15:05:48 +0000
Message-ID: <139948.rc726201586@nixpkgs.nixlore.dev>
In-Reply-To: <139948.rc718769702@nixpkgs.nixlore.dev>
References: <139948@nixpkgs.nixlore.dev> <139948.rc718769702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139948#discussion_r726201586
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

After discussion with @tshaynik, who is also working on jitsi for SoN, I decided to revisit this question and found that there was only [one line](https://github.com/NixOS/nixpkgs/pull/139948/files#diff-cec946bc9eaa5c58ac8717f7668f5b1d2fe7a508de9b240c5e145fe5edf86d82R357) (in jitsi-meet.nix) that needed to be changed to allow for independent use of `services.jibri.enable` (instead of `services.jitsi-meet.jibri.enable`). This doesn't change a lot, since jibri still needs to be run on a host that is running `services.jitsi-meet.enable` but it is still a minor improvement, and makes the jibri module work similarly in this regard to the other jitsi component modules in nixpkgs. I also changed the relevant option description docs to explain this to users. Ideally, there will be a refactoring done someday to allow for jibri to be run on a separate host from jitsi-meet (as recommended in the jibri docs), but I'm not going to try to work on that for this PR.
