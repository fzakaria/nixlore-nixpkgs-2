From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: Various fixes
Date: Tue, 04 Oct 2022 21:11:28 +0000
Message-ID: <191861.rc987333965@nixpkgs.nixlore.dev>
In-Reply-To: <191861.rc973803178@nixpkgs.nixlore.dev>
References: <191861@nixpkgs.nixlore.dev> <191861.rc973803178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191861#discussion_r987333965
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/client/default.nix b/nixos/tests/common/acme/client/default.nix
> @@ -9,6 +9,11 @@ in {
>      defaults = {
>        server = "https://${caDomain}/dir";
>        email = "hostmaster@example.test";
> +      # Avoid a random 0-8 minute sleep when testing renewals.
> +      # We are not using LE servers in testing so this is not
> +      # going to impact their load.
> +      # See https://github.com/go-acme/lego/issues/1656
> +      extraLegoRenewFlags = ["-no-random-sleep"];

Yeah, agreed on adding no-random-sleep to the default options. To avoid triggering renewals on all upgrading systems, I am hard-coding it into the module's `renewFlags`. A random sleep during the execution of lego will needlessly delay the runtime of the service thus also delaying startup times for dependent systemd services, which is definitely unwanted in all cases.

I'll add FixedRandomDelay for the sake of it too.
