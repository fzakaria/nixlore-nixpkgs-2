From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully: 1.1 -> 1.4-00
Date: Thu, 02 Jul 2020 03:27:39 +0000
Message-ID: <91386.rc448727710@nixpkgs.nixlore.dev>
In-Reply-To: <91386.patch.772ce9d8702e@nixpkgs.nixlore.dev>
References: <91386@nixpkgs.nixlore.dev> <91386.patch.772ce9d8702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91386#discussion_r448727710
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bully/default.nix b/pkgs/tools/networking/bully/default.nix
> @@ -1,33 +1,32 @@
> [...]
>    meta = with stdenv.lib; {
>      description = "Retrieve WPA/WPA2 passphrase from a WPS enabled access point";
> -    homepage = "https://github.com/aanarchyy/bully";
> -    maintainers = with maintainers; [ edwtjo ];
>      license = licenses.gpl3;
> +    maintainers = with maintainers; [ edwtjo ];
>      platforms = platforms.linux;
> +    inherit (src.meta) homepage;

I see this change occur every once in a while... Is there a good reason behind it?

I really like the presence of an explicit homepage so when I'm reviewing PRs (like this), all I need to do is select the URL to open it in a new tab, instead of having to type `https://github.com/.../...` or something to check it out.

I'd like to humbly request this be reverted back to an actual URL (but, in the end, it's up to you).
