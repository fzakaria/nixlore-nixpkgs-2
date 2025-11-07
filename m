From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Fri, 07 Nov 2025 08:12:33 +0000
Message-ID: <245511.c3501213718@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#issuecomment-3501213718
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #256625 added `fw_printenv` and `fw_setenv` to `ubootTools`. Should we remove them again? Otherwise the two tools will be both in `ubootTools` and `ubootEnvTools`.

I would go with removal. Those tools have different targets. `ubootTools` are for preparing images, while `ubootEnvTools` are intended to be packed in those images. Yes, there can be use cases that use both, but build is separate in U-Boot itself, so I do not think that it is worth it to keep it in a single package.
