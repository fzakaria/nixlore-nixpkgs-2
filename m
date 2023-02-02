From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/licenses: default is too permissive
Date: Thu, 02 Feb 2023 19:33:22 +0000
Message-ID: <209364.c1414261981@nixpkgs.nixlore.dev>
In-Reply-To: <209364@nixpkgs.nixlore.dev>
References: <209364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209364#issuecomment-1414261981
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, well, that could sometimes work, because there are cases where source code (input) license doesn't match binary (output) license.  For example, consider ffmpeg, whose outputs are licensed differently depending on configure options, or a package with MPL-2.0 licensed source code that links a GPL-3.0-only library, so the resulting binary is GPL-3.0.  The former case is something the current system can handle, but I'm not sure a FOD-based system could.  The latter case is not something we handle very well in Nixpkgs, but if we're changing how things work _anyway_ it's something that's probably good to think about.
