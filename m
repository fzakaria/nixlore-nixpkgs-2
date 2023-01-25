From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Plasma 5.27
Date: Wed, 25 Jan 2023 11:31:59 +0000
Message-ID: <211767.c1403469812@nixpkgs.nixlore.dev>
In-Reply-To: <211767@nixpkgs.nixlore.dev>
References: <211767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211767#issuecomment-1403469812
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's weird, the tiling overlay works just fine for me (both Wayland and X11). I'll check flatpak-kcm.

By creating a "new user" (I `rm -r`'d a test account's home directory), I am also able to get the tiling overlay to work. ... I should have tested before/after too. I still have to figure out why it is not working on my main user. (I tried removing some of the cache directories, but it made no difference)

For the flatpak-kcm, I tried installing an application on the new user but nothing showed up. I then realized that it may be due to user(/system) remotes(/packages). On my main user, I setup a flatpak remote for the system and then installed a few packages. They all showed up in the settings. (I'm going to guess that this is an upstream bug)

![Screenshot from 2023-01-25 07-29-35](https://user-images.githubusercontent.com/53281855/214552444-a1df8531-220c-44a3-b6c0-c2d0a2a3667e.png)

Edit 2023-01-27: The issue with user flatpaks was [reported](https://bugs.kde.org/show_bug.cgi?id=464532) and [fixed](https://invent.kde.org/plasma/flatpak-kcm/-/merge_requests/25)
