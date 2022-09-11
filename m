From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Sun, 11 Sep 2022 17:43:48 +0000
Message-ID: <188187.c1243010503@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243010503
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I managed to create a working flake for this which should work standalone: https://github.com/zaethan/CemuFlake
However, when trying to run the result, Cemu complains that it cannot write into its own directory, so one has to copy the result/bin folder somewhere else and add writing permissions. But this seems to be just how Cemu works and either needs to be changed on their side (using standard .config/.local directories) or which needs to be patched to use another (writable) directory.
For now however, copying the result somewhere else lets me start cemu and even load into a game, although I probably hit https://github.com/cemu-project/Cemu/issues/217 right in the opening cutscene.
