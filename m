From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 15:49:09 +0000
Message-ID: <225292.c1500918804@nixpkgs.nixlore.dev>
In-Reply-To: <225292@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#issuecomment-1500918804
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned before, I would really like it, if the ipu6 specific bits of the v4l2-relayd config would be encapsulated in the ipu6 module.
> 
> wdyt?

so you're effectively suggesting these changes here:
- remove the `icamerasrc` dependency from `v4l2-relayd`-service and make it configurable from the outside (eg via `extraGstreamerPackages`)
- make the gstreamer-plugin that is used as `input` configurable (eg via `input.gstreamerPipeline`)

and combine that with adding `v4l2-relayd.instances`.
right ?
