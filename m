From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 12.0.0 -> 12.1.1
Date: Thu, 03 Aug 2023 08:43:17 +0000
Message-ID: <246700.c1663545628@nixpkgs.nixlore.dev>
In-Reply-To: <246700@nixpkgs.nixlore.dev>
References: <246700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246700#issuecomment-1663545628
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kiwix-tools` builds and deploys fine, but the other main user -- `kiwix` -- fails the build:
```
error: builder for '/nix/store/vwal020imivg2spmnwja6znd5zakkkci-kiwix-2.3.1.drv' failed with exit code 2;
       last 10 log lines:
       >   277 |         download = mp_downloader->startDownload(book.getUrl(), options);
       >       |                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                                |
       >       |                                                std::shared_ptr<kiwix::Download>
```
[upstream](https://github.com/kiwix/kiwix-desktop) hasn't tagged a new build, but [there are some details about the lib bump](https://github.com/kiwix/kiwix-desktop/issues/964): we can wait 2 months for the next `kiwix` release, or copy Arch and cherry-pick the commit referenced in that thread onto 2.3.1.

@ajs124 since none of the bug fixes seem critical, i'm gonna sit on this til the next `kiwix` release. but if you're in a hurry and prefer to cherry-pick that fix for `kiwix` then the rest LGTM.
