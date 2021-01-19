From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 19 Jan 2021 15:20:13 +0000
Message-ID: <100655.c762911158@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762911158
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info! By the way, I have to say: working on pressure-vessel's and libcapsule's code bases was very enlightening. I've used quite a bit of C before, but just as a student and in little projects. Seeing something professional and not expert only was quite the experience.

About the NixOS paragraph: Indeed, that's mostly correct. One thing I would add is that proprietary binaries aren't a problem per se, if it's just that, we can mostly run patchelf on them, replacing the dynamic interpreter and runpath sections with known NixOS paths and/or wrap them to set environment variables and change the root. We have trouble when binaries either do a lot of runtime loading with hard-coded paths or download yet more binaries we can't touch. That's actually a problem in some open source cases as well, like for the Julia programming language. Steam and games are particularly difficult because it does both of these, and works globally on the users home directory, which nix doesn't usually touch, at least on NixOS. Despite these obstacles, I hope we can find a solution and get Steam + pressure-vessel to work, maybe this style of wrapping could be useful elsewhere as well.
