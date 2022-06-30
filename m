From: "stiglers-eponym" <stiglers-eponym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamerpresenter: use qt6
Date: Thu, 30 Jun 2022 23:15:34 +0000
Message-ID: <179654.c1171762968@nixpkgs.nixlore.dev>
In-Reply-To: <179654@nixpkgs.nixlore.dev>
References: <179654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179654#issuecomment-1171762968
X-GitHub-Login: stiglers-eponym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. In Qt6 I cannot run beamerpresenter with wayland, although I installed qt6.qtwayland. (in xwayland it works)
> 
> I don't think installing `qtwayland` globally would help. I added it to `buildInputs`. Can you try again?

Yes, it works now (tested in a fresh new installation of nix).

> > 2. Without installing extra packages for multimedia, the program crashes when it should try to play a video.
> 
> Which packages? This is not the case on Qt 5? Do you have a PDF I can try this with?

In Qt 5 the video would not play, but the program does not crash. I have not tested which packages are required in Nix. It should be Gstreamer and some of its plugins. In Arch I need `gst-plugins-good` and `gst-libav`.

As an example PDF you can use [this example.pdf](https://github.com/NixOS/nixpkgs/files/9023937/example.pdf). It requires a [video file `movie.mp4`](https://user-images.githubusercontent.com/46252273/176793046-6bbc353f-3983-448f-9a53-0f01d5080b57.mp4), which must be called `movie.mp4` and put in the same directory as the PDF. (You could use any mp4 video file for that.)
