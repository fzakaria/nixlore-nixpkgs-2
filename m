From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 20:30:36 +0000
Message-ID: <118232.rc637216354@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636864195@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636864195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637216354
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -0,0 +1,281 @@
> [...]
> +    )
> +
> +    with open("extensions.json", "w") as out:
> +        # Manually pretty-print the outer level, but then do one compact line per extension
> +        # This allows for the diffs to be manageable (one line of change per extension) despite their quantity
> +        for index, extension in enumerate(processed_extensions):
> +            if index == 0:
> +                out.write("[   ")

Yeah, that is what is weird. I would not consider the items with leading commas indented, there is only one space after the comma, which is consistent with typographic rules.
