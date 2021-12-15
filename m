From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl: some YouTube videos fail w/ `AttributeError: 'NoneType' object has no attribute 'group'`
Date: Wed, 15 Dec 2021 21:24:28 +0000
Message-ID: <150843.c995224840@nixpkgs.nixlore.dev>
In-Reply-To: <150843@nixpkgs.nixlore.dev>
References: <150843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150843#issuecomment-995224840
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, unfortunately youtube-dl seems to have "died" (it was always undermaintained, IIRC) without an official successor. We could consider deprecating the package. Might be worth checking how other Linux distributions handle this.

I have done some quick research a couple of days ago to look at the current situation.
Here are a few notes I made, in case it helps:

---

Unfortunately, youtube-dl seems unmaintained:
- Last release: 2021.06.06
  - https://github.com/ytdl-org/youtube-dl/releases/tag/2021.06.06
- Last commit: a8035827177d6b59aca03bd717acb6a9bdd75ada
  - https://github.com/ytdl-org/youtube-dl/commit/a8035827177d6b59aca03bd717acb6a9bdd75ada

And there are a lot of unanswered issues about it, e.g.:
- https://github.com/ytdl-org/youtube-dl/issues/29965
- https://github.com/ytdl-org/youtube-dl/issues/29842
- https://github.com/ytdl-org/youtube-dl/issues/29872
- https://github.com/ytdl-org/youtube-dl/issues/30098
- https://github.com/ytdl-org/youtube-dl/issues/30183
- https://github.com/ytdl-org/youtube-dl/issues/30267
- https://github.com/ytdl-org/youtube-dl/issues/30317

There is no official successor but fortunately things seem to converge
on the yt-dlp fork:
- https://github.com/yt-dlp/yt-dlp
  - Latest release: https://github.com/yt-dlp/yt-dlp/releases/tag/2021.12.01
  - 12,123 stars
  - "yt-dlp is a youtube-dl fork based on the now inactive youtube-dlc.
    The main focus of this project is adding new features and patches
    while also keeping up to date with the original project"
- Mentioned on the Wikipedia page: https://en.wikipedia.org/wiki/Youtube-dl
  - "Numerous forks exist of the project, including yt-dlp, with 11.4k stars."
- Recommended by most people
- https://wiki.archlinux.org/title/Youtube-dl
  - "Various forks of youtube-dl also exist and may contain additional
    features, in particular yt-dlp adds support for more sites,
    downloading comments, improvements to format preferences, and other
    changes."
  - https://wiki.archlinux.org/title/Talk:Youtube-dl
    - "Project Inactivity: I don't have a particular idea of the best
      way to add this to the page, but it's worth noting that ytdl in
      not currently maintained, and lots of people have switched to a
      fork called yt-dlp. There's a package for it in the community
      repo. See: https://github.com/ytdl-org/youtube-dl/issues/29965 for
      a little info. on project status. — rjt (talk) 14:17, 3 December
      2021 (UTC)"
- https://github.com/haruhi-dl/haruhi-dl
  - "This project has ended. Our forces have moved into contributing to yt-dlp."
- https://github.com/blackjack4494/yt-dlc
  - Now dead as well
