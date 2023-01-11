From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qca-qt5: unbreak on darwin
Date: Wed, 11 Jan 2023 16:05:45 +0000
Message-ID: <209801.c1379038520@nixpkgs.nixlore.dev>
In-Reply-To: <209801@nixpkgs.nixlore.dev>
References: <209801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209801#issuecomment-1379038520
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! Two days ago I dusted off #157862 and locally rebased to master (I'm not pushing to the branch so I don't keep spamming darwin-maintainers just yet). Right now I'm at the highly annoying stage of getting all the dylibs to link correctly by manually running `install_name_tool` on every combination of every dylib being referred to from all the random frameworks, but every time I fix one link error I've gotta re-run the whole build, so it's slow going. I hope in the next couple of days that I finally get through it all and can get it to load.

As soon as QGIS actually builds and starts up I'll push the branch and we can hopefully merge that without much fuss. My preference would be to move all the fine-tuning to later PRs -- there's a strong chance that there'll still be little breakages with the various components, but getting something going is better than waiting for every little bit to be ironed out.
