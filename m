From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] darwin: check apple headers
Date: Sat, 30 Jan 2021 03:33:11 +0000
Message-ID: <109368.rc567190333@nixpkgs.nixlore.dev>
In-Reply-To: <109368.rc567017489@nixpkgs.nixlore.dev>
References: <109368@nixpkgs.nixlore.dev> <109368.rc567017489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109368#discussion_r567190333
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/removefile/default.nix b/pkgs/os-specific/darwin/apple-source-releases/removefile/default.nix
> @@ -1,4 +1,4 @@
> -{ appleDerivation }:
> +{ appleDerivation, headersOnly ? true }:

The origin purpose is marking them headersOnly and to add `meta.broken = ! headersOnly;`, and Libsystem can explicitly use those headersOnly version later. This is sort of reminder of incomplete packages (we don't compile at all), to avoid others misusing. I will drop them later.

Is there a better way to leave that message? (modify `name` or comment in code only?)
