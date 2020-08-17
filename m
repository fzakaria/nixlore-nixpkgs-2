From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for fontconfig-conf fails on unstable
Date: Mon, 17 Aug 2020 20:34:25 +0000
Message-ID: <95685.c675099709@nixpkgs.nixlore.dev>
In-Reply-To: <95685@nixpkgs.nixlore.dev>
References: <95685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95685#issuecomment-675099709
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/08/2020 21:48, pbogdan wrote:
> Same failure as romildo if I set `fonts.fontconfig.includeUserConf` to `false`. If I set it to true... https://github.com/NixOS/nixpkgs/issues/95712
> 

Yes, I forgot to add that the line in question seems to imply that
option triggers the `rm` command that fails.

More specifically, in nixos/modules/config/fonts/fontconfig.nix, I can
build my system if I comment out lines 207 to 209.
