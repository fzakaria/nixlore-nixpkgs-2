From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.pbdZMQ: use zeromq from nixpkgs instead of vendored copy
Date: Mon, 03 Jul 2023 07:53:00 +0000
Message-ID: <241051.r1510589180@nixpkgs.nixlore.dev>
In-Reply-To: <241051@nixpkgs.nixlore.dev>
References: <241051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241051#pullrequestreview-1510589180
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes are not darwin specific. I checked the package and they vendor zeromq and revert to it when not found during build. You ran into problems with this on darwin because their vendoring is broken on darwin. We should fix this more generally though, since we don't want to use the vendored copy. Can you include pkg-config and zeromq for all architectures?
