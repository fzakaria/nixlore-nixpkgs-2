From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 23 Jan 2021 14:14:58 +0000
Message-ID: <100655.c766085864@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766085864
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ashkitten,

I have a task to take care of right now, but I will take a look later. While I do that, a few things you can test and that caught my eye:

- The steam-fhsenv expression adds two dependencies described to be for SteamVR, we could try adding those to the provider as well;

- Currently, we don't have enough information to pinpoint a cause, and I can't think of anything else that might affect VR, so we need to perform some experiments;

- The first thing that comes to mind, is to try and leave my changes on, and try to start SteamVR with older proton, if that's possible. None of what I did should be used on older proton, so if it works, the issue lies in the sysroot or pressure-vessel, else it lies on the Steam Client;

- If the previous test fails, the next one would be to partially apply my changes. This can be done by using my repo to build your system, but not turning on `programs.steam.enable`, and just adding steam to the system packages. This should also not pull my changes. First, try running with 5.13, it should fail. If it doesn't, there's an issue with my expression. If it does fail, try again with older proton. If that fails also, we can confirm Steam Client's wrapping as the culprit. If it succeeds, well, I'm not sure what that means;

- ~A final test would be to use my repo, but without my commits applied. This checks if there was some recent change to nixpkgs that helped with SteamVR. In that case, I can just pull it.~ Edit: I just checked, there have been no new commits to steam since I last pulled, so I don't think it can be this.
