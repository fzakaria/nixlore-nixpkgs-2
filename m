From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.12.1 -> 1.12.2
Date: Sun, 11 Jul 2021 13:14:36 +0000
Message-ID: <129094.c877797924@nixpkgs.nixlore.dev>
In-Reply-To: <129094@nixpkgs.nixlore.dev>
References: <129094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129094#issuecomment-877797924
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elixir-lang/elixir/commit/62e1d7137728396776eedb54e3174113b428806f changed the way Elixir looks for some dependencies. Instead of using `erl_prim_loader.get_file`, which would look in the paths from `ERL_LIBS` env variable (which is set by the setup-hooks), it now uses `File.read` to read the files from the build dir directly and doesn't respect `ERL_LIBS` variable anymore.

I think this change should not have been made by upstream in a fix release.
