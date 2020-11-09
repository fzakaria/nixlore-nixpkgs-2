From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Mon, 09 Nov 2020 10:57:41 +0000
Message-ID: <101933.c723937933@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-723937933
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Unsandboxed systems are not officially supported for as far as I know. Hence I think it shouldn't block this PR. I've many times encountered such weird issues in user's reports which seem like fundamental issues in building any package.

I would say, a PR that improves purity in a way only visible on an unsandboxed system, and does not break anything on other systems, that should be merged. So not reject-fixes unsupported, but also not a blocker, especially not when even sandboxed builds are already tricky enough.

If you need it, you can always just build Julia on a Nix installation either with root or with user namespaces (preferably the former) and nix-store --export/--import it to the over-restricted machine… hopefully «just grab from binary cache» will also come back as an option!
