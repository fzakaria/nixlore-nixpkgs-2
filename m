From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 19:07:15 +0000
Message-ID: <189321.c1234674502@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#issuecomment-1234674502
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In what situations would this be preferable to the current system of adding the necessary cudaPackages (or equivalently cudatoolkit) to the RUNPATH of individual packages based on their needs? Why introduce a global installation in a privileged location?

Situations where cuda availability isn't critical, but a nice-to-have. AFAIK, lots of software may want to make use of cuda, but defaults to a less hardware-accelerated code path if it can't find it.

Deferring to individual package mantainers also isn't as scalable, meeting the assumptions of many downstream consumers seems to be a better user experience.
