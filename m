From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Mon, 14 Dec 2020 10:06:37 +0000
Message-ID: <106000.rc542260178@nixpkgs.nixlore.dev>
In-Reply-To: <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.patch.1c8c134972b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r542260178
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -320,18 +337,13 @@ let
>          # preparing for autoconfig
>          mkdir -p "$out/lib/${firefoxLibName}/defaults/pref"
> 
> -        cat > "$out/lib/${firefoxLibName}/defaults/pref/autoconfig.js" <<EOF
> -          pref("general.config.filename", "mozilla.cfg");
> -          pref("general.config.obscure_value", 0);
> -        EOF
> +        echo 'pref("general.config.filename", "mozilla.cfg");' >> "$out/lib/${firefoxLibName}/defaults/pref/autoconfig.js"

Is there a reason for touching this part?
The only semantic change I see here, is appending instead of (potentially) overwriting `autoconfig.js`.. and given its nature (its content should be very much fixed for our purposes) I find overwriting it clearer.
