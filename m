From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Wed, 25 Jan 2023 14:59:31 +0000
Message-ID: <211867.c1403752320@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1403752320
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it has problem with using local/system/environment variables.

I guess it is rather that the previous package does not expose `scilab-bin` and other binaries, which are called by `scilab` or other wrappers and shouldn't be run directly.

For the other issue, this could be related to the fact that `autoPatchelfHook` removes all references to FHS libraries. So fixing NixOS support may break support for other Linux...
