From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit_9: fix vector intrinsic compiler errors
Date: Fri, 18 Dec 2020 04:46:52 +0000
Message-ID: <107131.c747865027@nixpkgs.nixlore.dev>
In-Reply-To: <107131@nixpkgs.nixlore.dev>
References: <107131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107131#issuecomment-747865027
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear reviewers,

The issue this fixes manifests during nvcc invocation so it can be reproduced without needing any nvidia drivers or hardware.

Links to gcc commits reverted:
https://github.com/gcc-mirror/gcc/commit/ec434f449ddead7da2248b6fe1018e76b71145aa
https://github.com/gcc-mirror/gcc/commit/1992881bde049433d2585b3fe6f25b80420cd296

The first is just a mass renaming (no functional changes) which needs to be reverted before the older patch applies. The second is the actual function signature fix, which when reverted fixes the incompatiblility with the pre-9.2 cudatoolkit.
