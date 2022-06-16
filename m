From: "Yureien" <Yureien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 16 Jun 2022 19:14:04 +0000
Message-ID: <176819.c1158040094@nixpkgs.nixlore.dev>
In-Reply-To: <176819@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#issuecomment-1158040094
X-GitHub-Login: Yureien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry my bad, it was using cached values (which it obtained when I was testing the app inside nix-shell). Should I use `autoPatchelfHook` like this:
```nix
  nativeBuildInputs = [ autoPatchelfHook cmake pkgconfig ];

  runtimeDependencies = [ pciutils ];

  buildInputs = runtimeDependencies;
```
  
or should I create a wrapper for it which sets LD_LIBRARY_PATH? Which one is more preferable? @06kellyjac 
  
Preferably, I guess it would be the best if we don't install them as dependencies? Since they're optional modules?
