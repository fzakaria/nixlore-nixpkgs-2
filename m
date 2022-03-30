From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql: remove asserts
Date: Wed, 30 Mar 2022 16:01:50 +0000
Message-ID: <166425.c1083327928@nixpkgs.nixlore.dev>
In-Reply-To: <166425@nixpkgs.nixlore.dev>
References: <166425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166425#issuecomment-1083327928
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you hitting these asserts? The intention behind them is that when they fire, they ought to be cleaned up altogether as the fix guarded by them is no longer necessary. This wouldn't be as apparent with `meta.broken`.

If you are switching out versions and want to skip the `configuration-common.nix` overlay, you can override `configurationCommon = (self: super: {});`.
