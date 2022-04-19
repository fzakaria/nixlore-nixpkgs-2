From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Tue, 19 Apr 2022 17:21:58 +0000
Message-ID: <168981.rc853315936@nixpkgs.nixlore.dev>
In-Reply-To: <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r853315936
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -269,7 +274,7 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
>          f"Done. Writing results to extensions.json ({len(processed_extensions)} extensions in total)"
>      )
>  
> -    with open("extensions.json", "w") as out:
> +    with open(os.path.join(os.path.dirname(os.path.realpath(__file__)), "extensions.json"), "w") as out:

Maybe factor out the entire expression into a variable, since it's now sufficiently complex and used three times in the code.
