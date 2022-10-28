From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonRelaxDepsHook` fails to find the appropriate wheel file
Date: Fri, 28 Oct 2022 20:45:56 +0000
Message-ID: <198342.c1295448883@nixpkgs.nixlore.dev>
In-Reply-To: <198342@nixpkgs.nixlore.dev>
References: <198342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198342#issuecomment-1295448883
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried hacking around the issue by renaming my whl file in `preBuild` and this helps `pythonRelaxDepsHook` to find the whl file, but now there's a new error `Missing tensorflow-2.9.1.dist-info/RECORD file` in the step here:
https://github.com/NixOS/nixpkgs/blob/15491e727dbde6cd4d1c9b1579d64164dd8054df/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh#L69

So really what we need is a way for `pythonRelaxDepsHook` to respect whl files with non-standard wheel names.
