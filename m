From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include upstream udev rules
Date: Mon, 31 Oct 2022 18:48:43 +0000
Message-ID: <198823.c1297522244@nixpkgs.nixlore.dev>
In-Reply-To: <198823@nixpkgs.nixlore.dev>
References: <198823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198823#issuecomment-1297522244
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: Weird.
Without this PR, `systemd-analyze cat-config udev/rules.d` still contains `90-vconsole.rules`, but my TTY font is changing back to the default after GPU driver loaded (somewhere after staging 2 with one second of black screen), and are keeping this state.
With this PR, my TTY font correctly respects `console.font` both before and after the GPU driver loading (the black screen).
