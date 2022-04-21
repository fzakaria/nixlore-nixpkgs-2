From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Thu, 21 Apr 2022 13:55:16 +0000
Message-ID: <168981.rc855213382@nixpkgs.nixlore.dev>
In-Reply-To: <168981.rc853315936@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.rc853315936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r855213382
X-GitHub-Login: jtojnar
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

I think variable indeed makes more sense than a repeated function call. Also you might want to consider [`pathlib.Path`](https://docs.python.org/3/library/pathlib.html#basic-use) for nicer syntax.
