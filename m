From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-scarlett-gui: Fix
Date: Wed, 19 Jul 2023 14:54:03 +0000
Message-ID: <244024.c1642244530@nixpkgs.nixlore.dev>
In-Reply-To: <244024@nixpkgs.nixlore.dev>
References: <244024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244024#issuecomment-1642244530
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first %F was copied from a neovim example desktop entry. After doing some digging it allows the entry to accept a list of files when executed.
As alsa-scarlett-gui does not accept any files as argument the %F should be safe to remove.
A suggestion for the sed command:
` sed -Ei 's/(Exec\s?=\s?).*/\1alsa-scarlett-gui\nTryExec=alsa-scarlett-gui/'  <filename>`
