From: "weiren2" <weiren2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix broken links to public assets
Date: Sun, 19 Feb 2023 05:28:28 +0000
Message-ID: <217025.c1435874527@nixpkgs.nixlore.dev>
In-Reply-To: <217025@nixpkgs.nixlore.dev>
References: <217025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1435874527
X-GitHub-Login: weiren2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So why either the email template or the public assets breaks? Are we incorrectly setting the working directory?

I'm not entirely sure. I think it's likely due to the working directory different from upstream.

Since I don't use any SMTP service in Outline, it's hard for me to test the issue related to email (as mentioned 06a70ad). Maybe @xanderio can elaborate more on this.

> Can we change:
> 
> https://github.com/NixOS/nixpkgs/blob/042598f1989709751cab749a94dffdba9e926593/nixos/modules/services/web-apps/outline.nix#L784
> 
> To `${cfg.package}/share/outline`
> 
> Move everything in `build` up a level and revert [06a70ad](https://github.com/NixOS/nixpkgs/commit/06a70adfa9c6f303306a595bb675465e40080311).

Actually this was my initial fix. I would prefer reverting changes in 06a70ad if we can resolve the email notification issue in some other way.
