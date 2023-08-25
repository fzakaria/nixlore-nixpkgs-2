From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phog: init at 0.1.3
Date: Fri, 25 Aug 2023 01:20:17 +0000
Message-ID: <251249.c1692619472@nixpkgs.nixlore.dev>
In-Reply-To: <251249@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249#issuecomment-1692619472
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following nix config seems to be how one would deploy this:
```nix
services.greetd = {
  enable = true;
  settings.default_session.command = "${pkgs.phog}/bin/phog";
};
```

i still can't quite get it to work even with the above suggestions though: phog appears in the process list but the screen remains black, nothing helpful in the logs. i'm cross compiling though: if you were to try this with native compilation or binfmt compilation maybe you'd see better results.

i'll explore more later.
