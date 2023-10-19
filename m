From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: add enableRealtime option
Date: Thu, 19 Oct 2023 19:21:03 +0000
Message-ID: <259066.c1771575290@nixpkgs.nixlore.dev>
In-Reply-To: <259066@nixpkgs.nixlore.dev>
References: <259066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259066#issuecomment-1771575290
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the implementation in this PR vs. my own local implementation, I circumvented all the wrapper infrastructure and applied the security wrapper not to `pkgs.sway` but to `pkgs.sway-unwrapped`. This might be the crucial difference here. I need to setup a machine/configuration where I can test this, I primarily use `security.pam.loginLimits` in conjuction with the `nixpkgs-wayland` overlay to keep sway and wlroots up to date (with `enableDebugging` this allows me too fix bugs caused by i.e. coredumps faster).
