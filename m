From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `interception-tools` service no longer working
Date: Fri, 27 May 2022 07:09:27 +0000
Message-ID: <126681.c1139347209@nixpkgs.nixlore.dev>
In-Reply-To: <126681@nixpkgs.nixlore.dev>
References: <126681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126681#issuecomment-1139347209
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this a bit. It turns out that udevmon is actually clearing the PATH before it uses `sh` to invoke the jobs it has been given. I filed https://gitlab.com/interception/linux/tools/-/issues/58 to track this.

That all said, @FireyFly's suggestion to get rid of the `plugins` directories in favor of explicit full paths sounds great to me!
