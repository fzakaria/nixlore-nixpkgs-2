From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.44.0 -> 0.45.0
Date: Thu, 01 Oct 2020 09:47:21 +0000
Message-ID: <99138.c702021490@nixpkgs.nixlore.dev>
In-Reply-To: <99138@nixpkgs.nixlore.dev>
References: <99138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99138#issuecomment-702021490
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The tests are supposed to be disabled, and they are not.

indeed, it's failing because `checkFlagsArray` gets quoted and treated as a single argument:
https://github.com/NixOS/nixpkgs/blob/302ef60620d277fc87a8aa58c5c561b62c925651/pkgs/build-support/rust/default.nix#L214
I'm going to submit a PR to fix `buildRustPackage` later
