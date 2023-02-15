From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Wed, 15 Feb 2023 07:35:02 +0000
Message-ID: <215482.c1430879648@nixpkgs.nixlore.dev>
In-Reply-To: <215482@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#issuecomment-1430879648
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is solved and merged, but there's something that kept me thinking... 🤔 

In https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1104640008 (final implementation), we're iterating over keys of an attrset that contains more than 80000 keys, and that's supposed to be OK in performance. But in https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1103631313 we would have been iterating (non recursively) over a directory that contains 4 subdirectories and that was supposed to produce a performance penalty. 

I'm not doubting it, but... could somebody explain to me how 4 iterations over a directory is more expensive that 80000 over an attrset? I'm just trying to learn. 😅
