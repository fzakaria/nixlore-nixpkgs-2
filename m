From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Fri, 19 Feb 2021 18:40:44 +0000
Message-ID: <112302.c782264868@nixpkgs.nixlore.dev>
In-Reply-To: <112302@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#issuecomment-782264868
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since unzip does not provide any libraries, the only behavioral difference would be when cross-compiling or in the presence of strictDeps=true. In the latter case it would actually be an improvement, because if it were true then calls to unzip (in buildInputs) would be invalid at build time.
