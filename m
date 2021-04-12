From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix qtPrepareTool function
Date: Mon, 12 Apr 2021 17:11:05 +0000
Message-ID: <118904.c817980268@nixpkgs.nixlore.dev>
In-Reply-To: <118904@nixpkgs.nixlore.dev>
References: <118904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118904#issuecomment-817980268
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Unsure about the Darwin one, I don't think application bundles are usually found on the PATH? Maybe the Darwin conditional one shouldn't be part of that elseif and should instead be looked up earlier, with the extensionless fallback still functional)

Confirmed that this fails to find `moc` on Darwin. Will restructure the patches to do `$${2} -> $${2}.pl -> platform-specific stuff`.
