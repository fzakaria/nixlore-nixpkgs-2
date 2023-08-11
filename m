From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: fix build by restoring p11-kit module installation path
Date: Fri, 11 Aug 2023 01:53:53 +0000
Message-ID: <248103.c1674127657@nixpkgs.nixlore.dev>
In-Reply-To: <248103@nixpkgs.nixlore.dev>
References: <248103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248103#issuecomment-1674127657
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked https://p11-glue.github.io/p11-glue/p11-kit/manual/devel-paths.html, so PKCS#11 modules ought to install files into `p11_module_configs`, which isn't possible in nixpkgs, the current patching method is ok. Just move it to postPatch.
