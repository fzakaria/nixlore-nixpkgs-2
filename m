From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 01 Oct 2022 09:47:22 +0000
Message-ID: <191369.rc985078771@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r985078771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +        with open(file, "a") as f:
> +            f.write(f"# Listing versions for {pname} from {url}\n")
> +
> +    page = requests.get(url)
> +    soup = BeautifulSoup(page.content, "html.parser")
> +    links = soup.find_all("a")
> +    for link in links:
> +        link_url = link["href"]

`<a name="anchor-name" />` is somewhat common.
```suggestion
        link_url = link.get("href", None)
        if link_url is not None:
            ...
```
