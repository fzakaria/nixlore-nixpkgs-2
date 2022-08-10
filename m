From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.9.0.beta4 -> 2.9.0.beta9
Date: Wed, 10 Aug 2022 21:45:51 +0000
Message-ID: <185820.c1211313136@nixpkgs.nixlore.dev>
In-Reply-To: <185820@nixpkgs.nixlore.dev>
References: <185820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185820#issuecomment-1211313136
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we were working on the update simultaneosly. Your PR is cleaner but I found the reason for the handlebars error Ryan mentioned :) The problem is indeed the missing `dist` directory which is used by Discourse code to find the dependency "chunks" that have to be included in the page. Unfortunately, the "file not found" exception gets ignored and nothing is rendered, which leads to the missing handlebars module.
