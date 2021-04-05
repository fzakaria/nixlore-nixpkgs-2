From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonzomatic: 2018-03-29 -> 2021-03-07
Date: Mon, 05 Apr 2021 20:34:20 +0000
Message-ID: <118602.c813633864@nixpkgs.nixlore.dev>
In-Reply-To: <118602@nixpkgs.nixlore.dev>
References: <118602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118602#issuecomment-813633864
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if wrapping the binary is a good idea in this case. End-users expect that if they provide no argument, the configuration file from the working directory gets read as seen [here](https://github.com/Gargaj/Bonzomatic/blob/59053815ae8f967476e6b68137357ad7f9d8bb3b/src/main.cpp#L73-L85) and as [described in the readme](https://github.com/Gargaj/Bonzomatic/tree/615f06df9590610537250685000b2447b6393c11#configuration). The proposed changes would change this behavior.
I think that leaving the config file in the bonzomatic directory of nixpkgs and maybe a comment in `default.nix` is sufficient.
