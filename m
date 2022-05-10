From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix usage of gappsWrapperArgs with binary wrapper
Date: Tue, 10 May 2022 10:41:26 +0000
Message-ID: <172315.c1122221914@nixpkgs.nixlore.dev>
In-Reply-To: <172315@nixpkgs.nixlore.dev>
References: <172315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172315#issuecomment-1122221914
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An actual fix would be to replace `wrapGAppsHook` with `(wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })`. That does create a single non-binary wrapper, which is fine.

That is certainly cleaner compared to relying on order in `nativeBuildInputs`. So do you suggest we do this for all affected packages, for the time being?
