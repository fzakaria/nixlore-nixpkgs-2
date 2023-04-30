From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools, protobuf: remove dev output
Date: Sun, 30 Apr 2023 17:09:09 +0000
Message-ID: <229148.c1529082309@nixpkgs.nixlore.dev>
In-Reply-To: <229148@nixpkgs.nixlore.dev>
References: <229148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229148#issuecomment-1529082309
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do need to find some solution for `propagatedNativeBuildInputs`. They inherently cause build platform contamination when cross-compiling, which results in much larger closure sizes than necessary. Even if the `dev` output solution didn't have other problems, its not really scalable because it requires every downstream package to have `dev` outputs as well to prevent contamination.
