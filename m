From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Fri, 03 Jun 2022 18:39:28 +0000
Message-ID: <175998.rc889235644@nixpkgs.nixlore.dev>
In-Reply-To: <175998.rc888573074@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.rc888573074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r889235644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -61,7 +62,11 @@ stdenv.mkDerivation rec {
>      libgudev
>    ];
>  
> -  mesonFlags = [ "-Dgtk_doc=true" "-Dman=true" ];
> +  mesonFlags = [
> +    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> +    "-Dman=true"
> +    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"

I did a quick readup. We are basically missing the GObject bindings to other languages.
What does that mean in practical terms? For example you couldn't load them in python anymore. I am not sure what could break there but I imagine that maybe you cannot load the library there or parse all DBus messages.

So sounds to me like that programs in languages other than C that use Gnome related things will break and GUI programs written in Python could break in unexpected ways.

https://source.puri.sm/Librem5/feedbackd/-/blob/master/libfeedback/meson.build#L83-118

https://source.puri.sm/Librem5/feedbackd/-/blob/master/doc/overview.xml#L28-30

TLDR: We should fix this rather than adding this everywhere.

@jtojnar did I misunderstand something?
