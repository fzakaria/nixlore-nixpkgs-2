From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Mon, 01 Feb 2021 18:25:26 +0000
Message-ID: <108414.rc568043680@nixpkgs.nixlore.dev>
In-Reply-To: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r568043680
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,136 @@
> [...]
> +                break
> +    except urllib.error.HTTPError as e:
> +        print("Got error. We're done. (This should be a 404)\n" + str(e))
> +        break
> +
> +print(f"Writing results ({len(extensions)} extensions in total)")
> +with open("extensions.json", "w") as out:
> +    # Manually pretty-print the outer level, but then do one compact line per extension

Having been part of this discussion I know why you are doing this. It is worth explaining that in one more sentence.

You could also add a check that ensures that it is still valid JSON after writing the file. Just to be sure you aren't creating an automation that automated generating garbage.
