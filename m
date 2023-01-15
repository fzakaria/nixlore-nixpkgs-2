From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Sun, 15 Jan 2023 07:13:10 +0000
Message-ID: <210663.c1383075300@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-1383075300
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, this should be on by default for interactive shells, so that regular users would see progress in their machines by default.

This will happen naturally when the new experimental CLI becomes the default one. That idea was for the meantime.

> This design won't introduce any more code paths for main/critical logic, that is managing behaviour, because it delegates formatting/progress-bar responsibility to progress reporting adapter, where each implementation can be independently unit tested.

The extra code paths I was talking about were different ways the nixos-rebuild shell script calls nix itself, since the status bar you're looking for only shows when the experimental CLI is used. We won't make the experimental CLI the default until it's ready to be, so adding a third path, determined by a flag, is pretty much the only way to support this for non-flakes until then.
