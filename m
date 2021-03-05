From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Fri, 05 Mar 2021 15:10:00 +0000
Message-ID: <115158.c791479386@nixpkgs.nixlore.dev>
In-Reply-To: <115158@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#issuecomment-791479386
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, we built everything from kodi in one go (kodi, their custom ffmpeg, assorted dvd libraries). That meant that everything took much longer than needed, so I split out ffmpeg first, so at least we didn't have to build that every time there was a change to kodi itself.

The plan (hope) was to do the same to the various other dependencies (the dvd libs), but I didn't get that working due to how the cmake files were done.

I don't know how much we gain from building those libraries separately in all fairness. They might be pretty quick, in which case this is perfectly fine.
