From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: add soapysdr plugin dependencies
Date: Thu, 07 Sep 2023 18:13:38 +0000
Message-ID: <253708.c1710583457@nixpkgs.nixlore.dev>
In-Reply-To: <253708@nixpkgs.nixlore.dev>
References: <253708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253708#issuecomment-1710583457
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jiegec  oh, this actually looks like what I wanted to do first. I did a quick grep over nixpkgs on soapysdr usages, but basically every other package just uses soapysdr-with-plugins, so I went with that to get things running quickly, but I can look into incorporating your way into the wrapper or if you beat me to, just replace this one.
To build this right, gr components machinery would probably have to be made aware of adding additional wrapper args if it doesn't already?

I'd also vote for including all the available soapysdr plugins by default, since gnuradio will show the blocks no matter what and the error message if you use the blocks without the plugins included is not really obvious.

On the darwin failure, I don't really see what the problem might be, it looks like the build is just timing out after 1h?

I'm actually at GRCon at the moment, so I'll probably only have time for more in-depth nixpkging after that, I just tried to get it working quickly to show people here some of the challanges and oportunities that nix provides for gnuradio and vice versa. If anyone of you is also there, let me know, but probably most nix folks are at Nixcon probably, it's ab bit of an unfortunate timing this year :)
