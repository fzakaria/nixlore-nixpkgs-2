From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 21:08:51 +0000
Message-ID: <177240.rc917139719@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc917060006@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc917060006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917139719
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pillow
> +    pynput
> +    pyside2
> +    streamdeck
> +    xlib
> +  ];
> +
> +  # Skip tests because they require an X server

I gave that a try, and it solved the missing X errors. But the tests don't seem to be working anyway, so all of the tests had to be skipped. I'm not sure how to debug them further.

Should I push the changes to use `xvfb-run`, even though all of the tests would be skipped? Or would it be better to leave it as-is?

[EDIT] Pushed changes in d5ad4bf4ce9bc9a50039ba5764b8df941d386275
