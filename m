From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: init at 0.14.1
Date: Sat, 09 Sep 2023 21:34:21 +0000
Message-ID: <197413.rc1320656539@nixpkgs.nixlore.dev>
In-Reply-To: <197413.patch.53f5456f3bf2@nixpkgs.nixlore.dev>
References: <197413@nixpkgs.nixlore.dev> <197413.patch.53f5456f3bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197413#discussion_r1320656539
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    # fix avahi path
> +    substituteInPlace src/platform/linux/publish.cpp \
> +      --replace 'handle = dyn::handle({ "libavahi-client.so.3", "libavahi-client.so" });' 'handle = dyn::handle({ "${avahi}/lib/libavahi-client.so.3", "${avahi}/lib/libavahi-client.so" });' \
> +      --replace 'handle = dyn::handle({ "libavahi-common.so.3", "libavahi-common.so" });' 'handle = dyn::handle({ "${avahi}/lib/libavahi-common.so.3", "${avahi}/lib/libavahi-common.so" });'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Sunshine is a Game stream host for Moonlight.";

Please read the contributing guidelines and fix this.
