From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Fri, 15 Apr 2022 18:44:28 +0000
Message-ID: <147050.c1100287124@nixpkgs.nixlore.dev>
In-Reply-To: <147050@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#issuecomment-1100287124
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this functionality belongs in a standalone program, something like an ipfs-pin-manager. This functionality should not be NixOS specific. It would also allow more flexibility, for example to specify a maximum number of concurrent pinning operations or the ability to periodically retry pinning ipns links that time out resolving because the publishing node is offline or the option to not pin large IDs on every start and assume the user hasn't unpinned them. One could then write a NixOS module for the program.
