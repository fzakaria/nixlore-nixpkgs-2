From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Tue, 09 Nov 2021 09:11:50 +0000
Message-ID: <124000.c963954246@nixpkgs.nixlore.dev>
In-Reply-To: <124000@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#issuecomment-963954246
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Doc building is "unfixable", I asked a dev and it just seems to take a long time to complete. See https://github.com/NixOS/nixpkgs/pull/124000#discussion_r752062756 for some measurements.

- ARM support I'm just not gonna bother, I think it's 32-bit-only.

- The date I *think* I've properly replaced everywhere? Build is still non-reproducible but due to the exotic build system it's hard for me to understand how to fix that.

I still wanna figure out how to do the wrapping properly. It'd be better to deduplicate the wrapping for `(1.9-)bin` and `v2` via `open-watcom-*` and `open-watcom-*-unwrapped`. Different compile targets may also need different `INCLUDE` paths (IA-16 DOS needs `/h`).
