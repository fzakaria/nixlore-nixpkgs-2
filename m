From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 15:09:23 +0000
Message-ID: <114024.c784269560@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-784269560
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SteamVR isn't reacting to the presence sensor or the base stations existence but that also happens when I revert the patches; I'll have to test that after the next reboot.

According to @smcv, due to being inside a bwrap container, pressure-vessel games can't rely on udev (see https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765770722), having to do things the hard way and re-implement input logic. Since the devices they test the most with are official console-style controllers, things like flight sticks, VR gear, racing sim gear etc. are more likely to face problems.
