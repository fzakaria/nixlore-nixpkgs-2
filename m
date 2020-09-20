From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Sun, 20 Sep 2020 22:25:10 +0000
Message-ID: <97781.c695844038@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-695844038
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @iclanzan I don't think that adding `nodejs` to `buildInputs` will actually help since this is loaded as a vim plugin as opposed to a binary that people launch directly. If you find otherwise then that would be a lot simpler, though.

This is correct, buildInputs will only make it available during build time, but not during runtime.

You will want to either add nodejs to the propagatedBuildInputs, or patch the source so that finds the nix store path
