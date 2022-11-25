From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.69.2 -> 1.73.1
Date: Fri, 25 Nov 2022 15:26:26 +0000
Message-ID: <201715.c1327627148@nixpkgs.nixlore.dev>
In-Reply-To: <201715@nixpkgs.nixlore.dev>
References: <201715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201715#issuecomment-1327627148
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `remove-node-download.patch` file skips the download of the Node executable that's packaged with the transpiled output -- this issue stems from `node-gyp` downloading Node headers for the purpose of compiling native code.

The patch in my comment directs node-gyp to the location of the headers on Mac as well as Linux. I suspect this issue is related, since it did work at some point: https://github.com/NixOS/nixpkgs/issues/195404

I'm also not certain whether OfBorg builds with `--pure`, without which the CI should build. Regardless, I'll leave an approve on this since I don't think it should be related to the version bump.
