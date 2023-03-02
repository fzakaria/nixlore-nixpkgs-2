From: "JonaEnz" <JonaEnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: fix file picker and `substituteInPlace`
Date: Thu, 02 Mar 2023 16:46:43 +0000
Message-ID: <219170.c1452186628@nixpkgs.nixlore.dev>
In-Reply-To: <219170@nixpkgs.nixlore.dev>
References: <219170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219170#issuecomment-1452186628
X-GitHub-Login: JonaEnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--replace "''${XDG...` commands seem to break substituteInPlace silently. Adding a backslash like `--replace "\''${XDG...` solves this issue.
The same problem exists in the substituteInPlace command for xdg-mime.
I don't know what the substitutions do and for what system configurations they are relevant, they have been there since the initial commit, maybe they have always been broken.
