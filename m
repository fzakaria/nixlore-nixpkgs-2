From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass.withExtensions: Bash completion does not work for extensions
Date: Wed, 15 May 2024 23:33:04 +0000
Message-ID: <183604.c2113650976@nixpkgs.nixlore.dev>
In-Reply-To: <183604@nixpkgs.nixlore.dev>
References: <183604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183604#issuecomment-2113650976
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream bug in pass's completion code; completions are supposed to be loaded on-demand, and pass's completion code should trigger a load when it is autocompleted. See how the bash completion code for `git` calls `_completion_loader "git-$command"`.
