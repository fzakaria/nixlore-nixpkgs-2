From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 22 Feb 2021 21:17:25 +0000
Message-ID: <112928.c783680707@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-783680707
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fridh so, just to be clear. You mean setting `profiledCompiler` to false by default (and not just in stdenv), and leave it up to the end-user to override that in an overlay or something. Is that correct?

This current proposal, only affects the gcc used in the stdenv (so hopefully anything nix itself uses to build), and leaves the optimizations on for the rest (my idea was: if you're doing software development and you want local gcc to go as fast as possible and not affect your development cycle).
