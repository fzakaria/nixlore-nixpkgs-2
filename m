From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Fri, 20 Aug 2021 12:26:27 +0000
Message-ID: <130380.rc692905073@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.75473c2d7002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r692905073
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -88,9 +88,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-settings-daemon = callPackage ./core/gnome-settings-daemon { };
>  
> -  # Pantheon is using ubuntu and elementary's patchset due to reasons
> -  # explained here -> https://github.com/elementary/greeter/issues/92#issuecomment-376215614
> -  # Take note of "I am holding off on "fixing" this bug for as long as possible."
> +  # Using 3.38 to match Mutter used in Pantheon

As `light-locker` is no longer used in Pantheon 6, want to experiment a little bit in 2df0402e4bbf69e01a2051b7042981dd28666fd1 to see if everything works if the upstream gnome-settings-daemon is used. Please leave a comment if you find something is becoming worse (locking should at least work in a VM).
