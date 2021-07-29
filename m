From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Thu, 29 Jul 2021 09:47:24 +0000
Message-ID: <131815.c888972828@nixpkgs.nixlore.dev>
In-Reply-To: <131815@nixpkgs.nixlore.dev>
References: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815#issuecomment-888972828
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that elixir-ls is using a function named fetch-mix-deps and mixRelease that uses latest elixir by default.
The fix would be to have those function get passed elixir as an argument.
The problem is that those functions are used by other packages as well, so the change might involve something like 5 packages.
If you can do with the workaround for now, it would be the best. If anybody wants to work on this, I'm happy to provide feedback.
