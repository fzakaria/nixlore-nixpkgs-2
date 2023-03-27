From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the GitHub Copilot plugin in Rider
Date: Mon, 27 Mar 2023 15:53:11 +0000
Message-ID: <223399.c1485388911@nixpkgs.nixlore.dev>
In-Reply-To: <223399@nixpkgs.nixlore.dev>
References: <223399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223399#issuecomment-1485388911
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add  `rider` and `riderScript` to your packages; and because of the implicit usage, you don't actually need to install `steam-run` or `jetbrains.rider`.

Basically what we're doing is replacing the `rider` that everything normally calls with our own that runs the proper executable through `steam-run`.  (Decreasing the priority of the `jetbrains.rider` package allows us to overwrite it)
