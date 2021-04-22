From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: refine extraLayouts, add warnings an test commands
Date: Thu, 22 Apr 2021 10:04:14 +0000
Message-ID: <119952.rc618263107@nixpkgs.nixlore.dev>
In-Reply-To: <119952.rc617224401@nixpkgs.nixlore.dev>
References: <119952@nixpkgs.nixlore.dev> <119952.rc617224401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119952#discussion_r618263107
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -230,27 +230,55 @@ xkb_symbols &quot;us-greek&quot;
> [...]
> +<prompt>$ </prompt>echo "$(nix-build --no-out-link '&lt;nixpkgs&gt;' -A xorg.xkeyboardconfig)/etc/X11/xkb/"
> +</screen>
> +  </para>
> +  <para>
> +   Once the configuration is applied, and you did a logout/login
> +   cycle, the layout should be ready to use: try it by running
> +   <literal>setxkbmap us-greek</literal> and type
> +   <literal>&lt;alt&gt;+a</literal> (it may not get applied in your

i don't know. but without using the gnome layout indicator widget to switch layouts, the new layout doesn't propagate to the gnome x terminal (but it does to e.g. Emacs).

and without the logout/login cycle, it doesn't show up in the list of available layouts. (which makes sense, because otherwise why would it be needed to rebuild the entire X and Gnome and apps locally?)
