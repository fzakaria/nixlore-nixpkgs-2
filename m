From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: add cuda features, jellyfin-ffmpeg: fix CUDA tonemap
Date: Tue, 02 Aug 2022 18:46:12 +0000
Message-ID: <178278.c1203088668@nixpkgs.nixlore.dev>
In-Reply-To: <178278@nixpkgs.nixlore.dev>
References: <178278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178278#issuecomment-1203088668
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this Jellyfin ffmpeg change depend on the CUDA features? If so, we can probably just keep it in the same commit.
> 
> Looks like this was missed -- would just appreciate an answer for posterity. slightly_smiling_face

It's more the other way: adding CUDA support to `ffmpeg-full` translates to `jellyfin-ffmpeg` also enabling CUDA, *but* j-f's CUDA filters do not work correctly unless `--disable-ptx-compression` is set. Still, these changes should go hand-in-hand.
