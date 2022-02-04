From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: use resholvePackage
Date: Fri, 04 Feb 2022 19:50:28 +0000
Message-ID: <157641.rc799767686@nixpkgs.nixlore.dev>
In-Reply-To: <157641.rc799241392@nixpkgs.nixlore.dev>
References: <157641@nixpkgs.nixlore.dev> <157641.rc799241392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157641#discussion_r799767686
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -77,52 +96,171 @@ stdenv.mkDerivation rec {
> [...]
> -    procps
> -  ] ++ optional stdenv.isDarwin openssl
> -    ++ optional x11Support xclip
> -    ++ optional waylandSupport wl-clipboard
> -    ++ optionals (waylandSupport && dmenuSupport) [ ydotool dmenu-wayland ]
> -    ++ optionals (x11Support && dmenuSupport) [ xdotool dmenu ]
> -  );
> +  solutions = {

> there is no reason to comment something simple in my opinion.

As in outer, this is a **draft** of a change that uses an API that most of the maintainers/mentioned are likely not familiar with yet. The comments are for this audience, and I expect to pare them back to whatever the maintainers find helpful if the work moves forward.

> My impression is that this is _very_ complex.

This is, of course, the discussion the draft is here to start. Is a device with with all of its screws more complex than a device missing a few?
