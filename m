From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direnv tries to run bash from $PATH
Date: Fri, 29 May 2020 12:28:04 +0000
Message-ID: <89129.c635945410@nixpkgs.nixlore.dev>
In-Reply-To: <89129@nixpkgs.nixlore.dev>
References: <89129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89129#issuecomment-635945410
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting

    export DIRENV_BASH="$(nix eval -f ~/.nix-defexpr/channels/nixpkgs --raw bash)/bin/bash"

in `.zshrc` before 

    eval "$(direnv hook zsh)"

solves this for me.
