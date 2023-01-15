From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Sun, 15 Jan 2023 06:44:08 +0000
Message-ID: <210663.c1383070922@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-1383070922
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could add a flag to use the new CLI even for non-flake configs, though?

Ideally, this should be on by default for interactive shells, so that regular users would see progress in their machines by default.

For non-interactive shells it should be by default off, so CI/CD jobs or redirect to `| tee` produces usable logs.

> I'm not enthusiastic about nixos-rebuild getting more distinct code paths, though.

I'm writing this issue from user perspective as some kind of "User Story". Technically, it should be implemented in the most adequate way, which depends on experts for the given software.

I'm not sure how much hard-coding/coupling there is between progress reporting and formatting it to logs. Ideally, the business (system building) logic should be in control of behaviour, and there would be two implementations of a progress reporting adapter. One implementation would output plain long logs, and the other implementation would output a progres bar.

This design won't introduce any more code paths for main/critical logic, that is managing behaviour, because it delegates formatting/progress-bar responsibility to progress reporting adapter, where each implementation can be independently unit tested.
