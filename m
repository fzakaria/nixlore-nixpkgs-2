From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 01 Oct 2022 09:35:19 +0000
Message-ID: <191369.rc985076935@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r985076935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +import re
> +from bs4 import BeautifulSoup
> +
> +parser = argparse.ArgumentParser(description="lists all available versions listed for a package in a site.")
> +
> +os.environ.get('UPDATE_NIX_PNAME', '')
> +
> +parser.add_argument("--pname", default=os.environ.get('UPDATE_NIX_PNAME', ''), help="Name of the package.")

I would go with `os.environ.get("UPDATE_NIX_PNAME", None)` and make it fail more loudly. Also you used single quotes inconsistently with the rest here, maybe run `nix-shell -p black --run 'black pkgs/common-updater/scripts/list-directory-versions'` to enforce the formatting.

Also maybe add `required="UPDATE_NIX_PNAME" not in os.environ` kwarg to fail with a nicer message.
