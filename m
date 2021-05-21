From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 20:03:22 +0000
Message-ID: <118232.rc637200549@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636864195@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636864195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637200549
X-GitHub-Login: piegamesde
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

The idea is that the brackets `[]` are on the topmost level, without indentation. The items then are indented one level; four spaces. As per the usual style for lists without trailing commas, the commas are on the first level, and then comes the content with the indentation.
