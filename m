From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shells-environment: Consider putting local bin paths last
Date: Wed, 02 Mar 2022 14:10:33 +0000
Message-ID: <157383.c1056972358@nixpkgs.nixlore.dev>
In-Reply-To: <157383@nixpkgs.nixlore.dev>
References: <157383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157383#issuecomment-1056972358
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized that `environment.variables.PATH = "$PATH:$HOME/.local/bin";` has some weird effects.

It looks like setting `environment.variables` already has the effect of `<whatever you added>:$<ENV>`, so it ends up becoming like `$PATH:$HOME/.local/bin:$PATH`. It "works", but looks ugly.
