From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Sun, 25 Apr 2021 10:49:48 +0000
Message-ID: <119883.c826303231@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#issuecomment-826303231
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Turns out*, calling `toString` on a path actually converts to a string referring to the source file (not in `/nix/store`). So, this PR is very much broken. I am not planning to fix it any time soon.

The way I resolved the issue in my particular use case was by explicitly specifying all files in `extraFiles`.
