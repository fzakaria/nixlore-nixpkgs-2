From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing vim breaks remembering last file position
Date: Thu, 16 Sep 2021 21:23:19 +0000
Message-ID: <94350.c921257902@nixpkgs.nixlore.dev>
In-Reply-To: <94350@nixpkgs.nixlore.dev>
References: <94350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94350#issuecomment-921257902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when you use vim_configurable, vim stops reading your user configuration since it creates a wrapper that starts vim with `-u /nix/store/generate-vimrc`. Remembering cursor position is not a native feature so you lose the ability unless you copy the necessary config in vim_configurable with customRC for instance.
