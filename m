From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Mon, 20 Mar 2023 14:12:30 +0000
Message-ID: <222187.c1476309949@nixpkgs.nixlore.dev>
In-Reply-To: <222187@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#issuecomment-1476309949
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing FOD makes using overlays easier and avoids potential issues when something in the inputs changes which causes a FOD change.

Well, the idea is that even if the hash changes because the inputs change, the FOD doesn't have to be rebuilt because the actual output doesn't change (what @K900 said). The idea back then was to save resources on rebuilds, space and traffic both on NixOS infrastructure and on NixOS installations.

> Removing FOD makes using overlays easier and avoids potential issues when something in the inputs changes which causes a FOD change.

With overlays you mean people overriding the derivation also needing to update the hash? That's a valid UX concern.

I don't have an opinion either way since overriding linux-firmware shouldn't be necessary as one can simply add new firmware packages to `hardware.firmware`.
