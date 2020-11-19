From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Thu, 19 Nov 2020 22:57:25 +0000
Message-ID: <104045.c730688359@nixpkgs.nixlore.dev>
In-Reply-To: <104045@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#issuecomment-730688359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar order of build inputs matters since it can change the order setup hooks are run and we cannot guarantee arbitrary bash code commutes. Another example where it is a problem are environment variables like `PKG_CONFIG_PATH` – when multiple different derivations contain the same library, the first one found in the `PKG_CONFIG_PATH` will be chosen. I routinely encounter this when overriding subset of dependencies with `enableDebugging`, especially when dependency propagation comes into play.
