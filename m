From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Sat, 25 Jul 2020 11:39:21 +0000
Message-ID: <91084.c663845599@nixpkgs.nixlore.dev>
In-Reply-To: <91084@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#issuecomment-663845599
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell That worked, thanks! I did have to jump through a bunch of hoops though to make it work as a few things turned out to be broken on MacOS. All of the fixes below are needed to create an image on MacOS with the new implementation:
- #93757
- #93585
- #93601

And somehow unrelated, `/nix/store` permissions on the image need a fix to be able to run the image as a non root user: #93811

Thanks for the great work!
