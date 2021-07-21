From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Proton games don't start anymore
Date: Wed, 21 Jul 2021 11:00:29 +0000
Message-ID: <130699.c884099403@nixpkgs.nixlore.dev>
In-Reply-To: <130699@nixpkgs.nixlore.dev>
References: <130699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130699#issuecomment-884099403
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think the file itself is missing, but it is instead one of those misleading error messages, that pop up, when a binary can not be executed because a required `.so` file can not be found.

Based on previous pressure-vessel issues, I'm 99% sure you're right. There will be something missing from the library search path in the container created by pressure-vessel, probably for a NixOS-specific reason.

This might be a bug in pressure-vessel or a bug in NixOS' packaging for Steam, we don't have enough information to know which yet. We'll need to see more detailed logs: please see https://github.com/ValveSoftware/steam-runtime/issues/431 for details.
