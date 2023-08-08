From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 07:11:57 +0000
Message-ID: <247714.c1669035208@nixpkgs.nixlore.dev>
In-Reply-To: <247714@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#issuecomment-1669035208
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I rebased and tried just to make sure, but no, I cannot remove the `zigHook = zigHook.override` line. Just like `poop` requires it in the PR you linked (https://github.com/NixOS/nixpkgs/pull/247437), `dt` also only can build with Zig 0.11 and requires the override to build. (Unless there's some preferable way to configure the version of Zig)

_Edit: To be more clear, it has to be set because the default version of Zig is still 0.10, but this project must build with 0.11. I expect that 0.10 probably will be the default for a while._
