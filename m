From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Tue, 16 Jun 2020 07:25:57 +0000
Message-ID: <90456.rc440640003@nixpkgs.nixlore.dev>
In-Reply-To: <90456.rc440583971@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.rc440583971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r440640003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -1,30 +1,46 @@
> [...]
> -  makeWrapperArgs = [ "--set LC_TIME C" ldWrapperSuffix ]; # libpulseaudio.so is loaded manually
> +  makeWrapperArgs = [
> +    "--set" "LC_TIME" "C"
> +    ldWrapperSuffix
> +  ]; # libpulseaudio.so is loaded manually
> +
> +  postConfigure = ''
> +    makeWrapperArgs+=("--set" "GI_TYPELIB_PATH" "$GI_TYPELIB_PATH")

It did not really pick `GI_TYPELIB_PATH` for me. I assume I would need to add more dependencies like gtk3 to `buildInputs` but i3pystatus does not really need those.
