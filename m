From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Mon, 28 Mar 2022 13:16:13 +0000
Message-ID: <109133.c1080637336@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-1080637336
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally posted these comments in https://matrix.to/#/#mozilla:nixos.org:

> We could then leave the checkbox in about:preferences enabled, but disable the prompt when a website tries to use DRM.

This option, to me, seems like a not great option for us to apply ourselves, since it sort of silently breaks stuff in surprising ways for someone who doesn't know they have drm disabled.

From the perspective of principles it doesn't feel like a significantly complicated issue: setting drmSupport to true doesn't appear to actually do anything that harms the user except for defers the "okay but actually do you want to download the stuff?" choice to run-time. To me, this feels like a fairly respectful way to give the user the choice, and I don't think it warrants disabling that prompt in our default build.
