From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sun, 23 Oct 2022 17:00:47 +0000
Message-ID: <179899.c1288154755@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#issuecomment-1288154755
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while testing this we noticed that systemd specifiers in the environment remain unescaped in the generated unit, giving another source of differences between the unit and the job wrapper. that'll also need to be solved somehow, but it looks like that would be a multi-year effort since it'd have to touch unit file generation :confused:
