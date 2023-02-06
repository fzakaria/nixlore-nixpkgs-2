From: "ucyo" <ucyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Mon, 06 Feb 2023 05:03:49 +0000
Message-ID: <99301.c1418521256@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-1418521256
X-GitHub-Login: ucyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the update. I haven't had rustup installed via `nix-env` and still encountered the problem. The solution was to change the order of the packaging in `systemPackage`. Before it was `cargo rustup .. ` and now I install `rustup` before `cargo`. Haven't tried removing `cargo` from `systemPackages`.
