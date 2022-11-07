From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Mon, 07 Nov 2022 20:01:45 +0000
Message-ID: <194367.c1306118852@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1306118852
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed in #196781. It's not a true fix for the issue, but works around it because it seems to be caused by heavy use of Template Haskell. Ormolu/Fourmolu has a flag to disable TH usage at the expense of runtime performance (though it's basically unnoticeable).
