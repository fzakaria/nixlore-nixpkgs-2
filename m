From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 14:33:45 +0000
Message-ID: <144141.c959263682@nixpkgs.nixlore.dev>
In-Reply-To: <144141@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#issuecomment-959263682
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's ok for the fetcher to add this to its meta, but packages should provide their own changelog, because often enough, the github releases page is not the best changelog. 

This adds a changelog to packages that previously didn't have one, so while I guess that some packages do indeed have a better changelog somewhere, this isn't listed in `meta`.

> I usually rely on the plain URL being around in meta to quickly navigate to the project home or its changelog when editing or reviewing a package. While inheriting these values from the fetchers is a neat trick it does not improve the developer experience in my opinion.

Changelog are usually version-specific, and thus not clickable even when they _do_ specify a "full" url in the derivation due to interpolation with `${version}`

```
$ grep  -r  'changelog = "https://' pkgs  | wc -l
596
$ grep  -r  'changelog = "https://' pkgs  | grep '${version}' | wc -l
448
```

75%+ of "changelog =" entries are not clickable currently. 

I agree that it would be nice to have a cleaner way to open (derived) urls in a package.
