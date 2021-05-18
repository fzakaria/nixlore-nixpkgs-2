From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Tue, 18 May 2021 08:10:04 +0000
Message-ID: <123401.c842955802@nixpkgs.nixlore.dev>
In-Reply-To: <123401@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#issuecomment-842955802
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I fixed the `makeExtensible` usage, but I don't know why the original code did not work (and why it worked as part of all-packages), which makes me sad. The issue was, that somehow `callPackage` was taken from the outer scope, but it should be the same in all-packages, since there is also an external `callPackage` in scope there..
