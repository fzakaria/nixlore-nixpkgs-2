From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Tue, 30 May 2023 14:45:24 +0000
Message-ID: <229610.c1568566151@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1568566151
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ivan I found that there is a small regression in the `bootctl` printing logic introduced in this PR https://github.com/systemd/systemd/pull/27069. (which ironically was merged to fix another issue we ran into on NixOS).

I'm working on a patch to fix it upstream. 

How urgently do we need the `253.4` bump? I'd prefer fixing this bug first. 


if not we could replace the `bootctl status` call in `systemd-boot-builder` with a `strings` call and search for the version marker ourselves. that's probably also a bit more stable
