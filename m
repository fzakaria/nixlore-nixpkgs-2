From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor: update to Spyder 4 and Python 3.8
Date: Mon, 12 Oct 2020 08:00:18 +0000
Message-ID: <100126.c706950187@nixpkgs.nixlore.dev>
In-Reply-To: <100126@nixpkgs.nixlore.dev>
References: <100126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100126#issuecomment-706950187
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long comment @FRidh, I know you're busy, I'll try to be succinct.

The newer versions of cq-editor have replaced pythonocc with OCP (these are Python bindings to Opencascade). I've packaged OCP as part of this flake: https://github.com/marcus7070/cq-flake

I don't really want to include OCP into nixpkgs. It will require about 10 new Python modules, a pre-release version of Opencascade (and OCP will not work with any different versions), and the build time for just OCP is about an hour on my i7-7700K desktop.

On the other side, a CAD package is the perfect use for flakes. `nix run github:marcus7070/cq-flake/commit` is such a killer feature for CAD models. While I don't want to remove functionality from nixpkgs, I think almost all use cases would be improved by using the flake version over a direct usage of nixpkgs.

So I would like to leave nixpkgs in it's current state. If future updates to nixpkgs break `cq-editor` (beyond what simple patches can fix) then IMHO we should drop `cq-editor` rather that introduce new held back packages (like `spyder_3` vs `spyder`). Does that sound good to you @FRidh?

Also @rowanG077, are you currently using cq-editor from nixpkgs? Any thoughts on this?
