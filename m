From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 12:05:56 +0000
Message-ID: <172150.c1121012924@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1121012924
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Right, the smiley! ^^ I knew I saw that list at one point, but could not guess which line of the report to poke at and started doubting myself.

@SuperSandro2000 So, I was right that this is a GUI cascade but wrong about the source.

The majority of the rebuilds are because of both gtk4 and phonon-backend-gstreamer depending on gst-plugins-bad (which this touches in an incidental drive-by manner) which in turn depends on wildmidi (which this touches in an essential manner). Some of the Qt stuff is triggered by libkdegames depending on openal-soft (which this also touches, indepenently). Other parts of the Qt stuff seem to be spurious as they’re marked broken.

Overall, I think punting the wildmidi and the gst-plugins-bad changes to staging should redirect most of the avalanche—or we can just give up and decide this is going to be a large rebuild. Again, I’m clueless here, so please tell me if you want me to cherry-pick some things to a separate branch or something like that.
