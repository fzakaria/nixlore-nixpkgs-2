From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make getExe (writeScript x y) work
Date: Mon, 31 Jul 2023 16:38:18 +0000
Message-ID: <173675.c1658745644@nixpkgs.nixlore.dev>
In-Reply-To: <173675@nixpkgs.nixlore.dev>
References: <173675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173675#issuecomment-1658745644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be preferable for `writeScript` to return a `writeScriptBin x y + "/bin/${x}"`.
Unfortunately `overrideAttrs` doesn't seem capable of resetting `outPath` based on `outPath`, so that `overrideAttrs` would keep working as is. We could either add `finalDerivationOutputs` next to `finalPackage`, but my preferred option would be to factor out a `mkPackage` function that would allows us to construct the right behavior without much of the legacy and without the complexity of the `finalPackage` solution. I'll save that for when we have RFC 92 Dynamic Derivations though.
