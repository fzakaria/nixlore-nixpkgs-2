From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: confusing reference to podman-mac-helper
Date: Mon, 12 Dec 2022 02:47:27 +0000
Message-ID: <204874.c1345788348@nixpkgs.nixlore.dev>
In-Reply-To: <204874@nixpkgs.nixlore.dev>
References: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874#issuecomment-1345788348
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't found my notes but one idea I had was to have the podman binary that was being interacted with by the user (and would presumably be the correct/newer one) check that its own path matched what was listed in the plist. This would likely be a bit noisy as it would alert every time the store path changed, less noisy option could be a version check with the version embedded in the plist, less correct but would avoid getting stuck on an old version.

I've opened a PR to patch out the message.
