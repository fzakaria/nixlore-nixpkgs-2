From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud26: init at 26.0.0beta1
Date: Sat, 28 Jan 2023 20:59:43 +0000
Message-ID: <212912.c1407486874@nixpkgs.nixlore.dev>
In-Reply-To: <212912@nixpkgs.nixlore.dev>
References: <212912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212912#issuecomment-1407486874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am interested in running this on my staging infrastructure prior to the full launch, to validate the new release.

You can also do that with overlays very easily. If not we should adjust the packaging of nextcloud.

> we have plenty of other prerelease packages with `unstable-2023-01-28` version strings, and you have to manually opt in, what is the harm?

That statement is wrong. ``unstable-XXXX-XX-XX`` is used if there are no release tags or the latest release is years in the past and we would need to cherry-pick 10s of patches to make it work.

Normally we don't really want to ship beta versions of softwares. They do not work great with our stable release workflow and require more maintenance and work. They are the exceptions and we should only do it if there is a strong reason for it.

I don't see one here, so I am fully with @Ma27 .

Also backporting this to 22.11 is wrong. I am going to revert that in #213226
