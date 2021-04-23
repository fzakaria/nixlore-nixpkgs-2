From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Synchronize cross-stdenv LLVM input with pkgs.llvmPackages
Date: Fri, 23 Apr 2021 19:09:04 +0000
Message-ID: <107594.c825863034@nixpkgs.nixlore.dev>
In-Reply-To: <107594@nixpkgs.nixlore.dev>
References: <107594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107594#issuecomment-825863034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can use a overlay I would do this:
```
final: prev:
with prev; {
  llvmPackages =
    if targetPlatform.isRiscV then llvmPackages_latest else llvmPackages;
}
```
