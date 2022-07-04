From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: 1.4.3 -> 1.5.0
Date: Mon, 04 Jul 2022 01:21:18 +0000
Message-ID: <179616.c1173232692@nixpkgs.nixlore.dev>
In-Reply-To: <179616@nixpkgs.nixlore.dev>
References: <179616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179616#issuecomment-1173232692
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hash is mismatching again. (Tested on a new host. I moved computers.) Maybe it is because of 'fetchSubmodules := true;'. Is that really required? (I haven't tested. Just reporting the output of `nixpkgs-review`.) I'm not sure why it shows this way to me in two different hosts. I'll have a new look into this when I'm free.

With release 1.5.0, the source code includes 4 submodules (from the same author). It seems that enabling `fetchSubmodules` is not enough to use the module revision at the moment of the release, and the most recent revision is used.

Instead of enabling `fetchSubmodules`, I am going to download each submodule directly, using the revision linked to in the main source code at the released tag.
