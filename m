From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Tue, 01 Nov 2022 18:33:58 +0000
Message-ID: <199024.c1298945595@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1298945595
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you're trying to use reverse prime. Unfortunately, it doesn't work. I have a PR that I haven't worked on for a while now to try to add support.  The crash you're getting is where I'm stuck. If you'd like to look at the investigation that's happened so far, you might want to take a look. https://github.com/NixOS/nixpkgs/pull/165188

Edit: If you are looking for a temporary solution that works now, you should be able to use [prime sync](https://search.nixos.org/options?channel=22.05&show=hardware.nvidia.prime.sync.enable&from=0&size=50&sort=relevance&type=packages&query=nvidia+sync) instead and that should work.  The downside is that this will do all rendering on the nvidia gpu.
