From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-release: preserve fields from being excessively quoted
Date: Mon, 14 Mar 2022 09:15:04 +0000
Message-ID: <164068.c1066546406@nixpkgs.nixlore.dev>
In-Reply-To: <164068@nixpkgs.nixlore.dev>
References: <164068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164068#issuecomment-1066546406
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks a lot of existing checks for nixos, as it replaces ID=nixos with ID="nixos".
> If checks are broken, they should be fixed as there is nothing wrong with having the fields without spaces quoted as you correctly point out: Assignments that do not include these special characters may be enclosed in quotes too, but this is optional. Having a hardcoded list of fields seems like a suboptimal way to solve it, so in order of preference: 1. fix the places that break because they assume a literal ID=nixos (just out curiosity what exactly breaks?) 2. if the value contains characters outside A–Z, a–z, 0–9, quote it - otherwise don't. And this should be regardless of the field. A hardcoded workaround for 2 specific fields is not the way to go so NAK on this specific solution.

E.g [rust-analyzer’s vscode extension](https://github.com/rust-analyzer/rust-analyzer) (I patched it), [Airshipper](https://github.com/veloren/Airshipper/blob/7edecdf295ea85b27edea1e9579e66bb28ac4fad/client/src/nix.rs), probably many more unexpected scripts.
I think that introducing this may break too much many things, and that is generally unnecessary anyway, so 2 lgtm. I see the solution with hardcoding 2 fields as valid as those two fields have different constraints in /etc/os-release documentation.
