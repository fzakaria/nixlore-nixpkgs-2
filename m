From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unpack fails when there are two zip files in the srcs field of mkDerivation
Date: Sat, 21 Jan 2023 10:21:50 +0000
Message-ID: <166112.c1399223246@nixpkgs.nixlore.dev>
In-Reply-To: <166112@nixpkgs.nixlore.dev>
References: <166112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166112#issuecomment-1399223246
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into someone having this issue (Elnu on the nixos discord).

Completely fixing this would be kind of hard, but we can at least improve the error message. Stdenv should be using `cp -T` here so it complains about the target already existing.
