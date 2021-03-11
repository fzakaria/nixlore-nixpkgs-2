From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 22:03:03 +0000
Message-ID: <108414.rc592753811@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc592621718@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc592621718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r592753811
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -156,51 +160,71 @@ def process_extension(extension: Dict[str, Any]) -> Optional[Dict[str, Any]]:
> [...]
> +                        f"\tThis page only has {responseLength} entries, so it must be the last one."
> +                    )
>                      break
>          except urllib.error.HTTPError:
>              # Assume this error is a 404. We hit the last page; we're done.
>              break
> +
> +    from operator import itemgetter

It's really interesting how the same coding best practices for one language can be bad style or even anti-patterns in another.
