From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dpkg unpackCmdHook
Date: Tue, 07 Mar 2023 06:49:45 +0000
Message-ID: <219937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219937
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A common use case for `dpkg` is to unpack `.deb` packaged applications, to then repackage them in a derivation. This usually requires adding `dpkg` to `nativeBuildInputs` and setting `unpackCmd` to use `dpkg`, for example in the [teams package](https://github.com/NixOS/nixpkgs/blob/a2393d36477d114086e078a333850eda87ed6097/pkgs/applications/networking/instant-messengers/teams/default.nix#L57-L59). 

However, with a `setupHook` that adds a custom hook to `unpackCmdHooks`, it may be possible to remove the additional step of modifying `unpackCmd`, such as how `p7zip` does it. I'm not certain on how exactly this feature works, so I'm asking to make sure there's no downside to this approach. Would we have to modify existing packages using `dpkg` and `unpackCmd`? Maybe also add to the documentation the recommended way to use `dpkg` to extract `.deb` packages when packaging them.

If there's no issues, I'd be happy to open a PR attempting to do what's outlined in this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219937
