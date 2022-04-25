From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Mon, 25 Apr 2022 15:11:42 +0000
Message-ID: <111746.c1108703746@nixpkgs.nixlore.dev>
In-Reply-To: <111746@nixpkgs.nixlore.dev>
References: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746#issuecomment-1108703746
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig nevermind this seems to break the way the gitlab module works (my module contains 3 runners, the gitlab module creates the 3 but then remove 1 in a cyclic fashion). I will try your solution instead . 

EDIT: so in fact my technique should work, I just hadn't realized that the gitlab runner is registering the runners everytime, wich is quite different from what we did before. The current approach forces to keep a registration token around which could be seen as a security flaw vs just giving a runner token. I will subscribe to https://github.com/NixOS/nixpkgs/issues/158284
