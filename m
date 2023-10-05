From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: add agent.settings option
Date: Thu, 05 Oct 2023 17:02:13 +0000
Message-ID: <258347.c1749318842@nixpkgs.nixlore.dev>
In-Reply-To: <258347@nixpkgs.nixlore.dev>
References: <258347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258347#issuecomment-1749318842
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should avoid introducing `extraConfig` options after RFC42, unless it's unfeasible to generate the file from Nix.
In this case the format of gpg-agent.conf is very straightforward: it's just `<option> <value>` per line.
So, instead I would make a `programs.gnupg.agent.config` with a type like `attrsOf  str`.
