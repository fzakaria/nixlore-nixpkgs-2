From: "illode" <illode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Wed, 08 Nov 2023 22:14:01 +0000
Message-ID: <237216.c1802763973@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-1802763973
X-GitHub-Login: illode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also not immediately obvious is the fact that the `pkgs.substituteAll` nix function silently skips any variables with hyphens in them, e.g. `@serial-number@`.

When the bash `substituteAll` function is called manually, bash stops the user from creating an environment variable with a hyphen since they aren't allowed. I assume that that error gets lost in the build log when using `pkgs.substituteAll`.
