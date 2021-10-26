From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: jitsi-meet plugin's jibri.
Date: Tue, 26 Oct 2021 16:52:27 +0000
Message-ID: <132623.c952127902@nixpkgs.nixlore.dev>
In-Reply-To: <132623@nixpkgs.nixlore.dev>
References: <132623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132623#issuecomment-952127902
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A module for jibri was merged last night! https://github.com/NixOS/nixpkgs/pull/139948
From the master branch it can easily be enabled with the option `services.jitsi-meet.jibri.enable = true;`, and it is also planned to be included in the upcoming 21.11 release.
 
One limitation is that it has to be run on the same host as jitsi-meet. Based on my tests with small ~4 person calls, I would recommend a minimum of 5GB of memory on that machine. 

There is also a `services.jibri.finalizeScript` option that runs on the output video file when it is finished being recorded. There is [an example](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/jibri/default.nix#L132-L136) for this option of using rclone to upload videos to any of the [many storage providers](https://rclone.org/docs/) supported by rclone. I tested it with an upload to a Nextcloud instance over WebDAV. The finalize script could also be used for things like renaming files, or transcoding with ffmpeg for more compressed video.
