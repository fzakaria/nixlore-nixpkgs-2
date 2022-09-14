From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/desktops/gnome/extensions/update-extensions.py is broken
Date: Wed, 14 Sep 2022 22:08:38 +0000
Message-ID: <190483.c1247350053@nixpkgs.nixlore.dev>
In-Reply-To: <190483@nixpkgs.nixlore.dev>
References: <190483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190483#issuecomment-1247350053
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a weird one. I can confirm that the scrape results in duplicate entries. I tried exporting the raw data with

```python
    with open(updater_dir_path / "extensions-debug.json", "w") as out:
        json.dump(extensions, out, ensure_ascii=False, indent=2)
```

and then analyzing it with [`jq`](https://jqplay.org/). To see the duplicates, see `[.[] | "\(.uuid), \(.pk)"] | sort`, leave out the sort at the end and you'll notice that the duplicates are not necessarily adjacent (which was my first assumption). I then inspected one of the duplicated extensions with `[.[] | select(.uuid == "empathy-gwibber-in-usermenu-3.6")]` and convinced myself that the duplicates are indeed identical.

However, I did not manage to find any cases where the `pk` is used by different extension UUIDs.
