From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Tue, 11 Oct 2022 14:02:46 +0000
Message-ID: <192218.c1274740794@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1274740794
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia does something unusual in it's building process, namely symlinking the dynamic libraries to it's private folder under `/lib/julia`, to ensure dlopening the exact same copy of libraries at runtime. However the tool it uses to locate the path of the shared libraries, `libwhich`, is not that reliable, thus I patched that part out and let it find libraries in `RPATH` in stead. If there is an equivalent of `RPATH` on darwin, you may use that instead, or you can drop that one patch on darwin and hope it works.
