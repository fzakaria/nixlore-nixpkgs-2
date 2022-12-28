From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 12:10:22 +0000
Message-ID: <207109.c1366605637@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366605637
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a minute... The likely reason why our ``torch`` is working and the official docker image isn't working is probably this...
https://github.com/NixOS/nixpkgs/blob/0f0929f4aa73b731130be5f9ebe7426eb4c0661d/pkgs/development/libraries/rocclr/default.nix#L19-L27
IIRC shouldn't the 5600g be gfx8? If so, that's definitely why.
The official docker image isn't an option for you.
