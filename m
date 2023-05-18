From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-emoji: promises inexistent black-and-white version
Date: Thu, 18 May 2023 20:22:33 +0000
Message-ID: <221181.c1553600800@nixpkgs.nixlore.dev>
In-Reply-To: <221181@nixpkgs.nixlore.dev>
References: <221181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221181#issuecomment-1553600800
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we have a standard procedure or any way of getting around the API key? 

No idea. I suspect a core nix dev would have a way to handle secret keys (as they're probably necessary for hydra builds and such)... But I'm very inactive in Nix and Nixpkgs development so I wouldn't even know where to ask.

> If I wrote my own overlay, is there a resource you can point me to to pass an API key to fetchTarball or something like that?

I've [seen a few packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20fromJSON&type=code) like [plausible](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/web-apps/plausible/) where a script is used to download the json and then processed it with builtins.fromJSON. I guess it would be fine to write it to take the API key as a variable and leave a comment for the maintainers about the issue and how they can circumvent the problem by using the side-bar explorer and manually copy-paste the updated json... It ain't pretty but it will leave the repo with a reproducible copy of the json so...
