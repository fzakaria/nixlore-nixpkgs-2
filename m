From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openresty: disable perl module by default
Date: Fri, 12 Jun 2020 04:58:25 +0000
Message-ID: <89344.c643065262@nixpkgs.nixlore.dev>
In-Reply-To: <89344@nixpkgs.nixlore.dev>
References: <89344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89344#issuecomment-643065262
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I fail to express what I am actually annoyed by.

You replace `perl=null` with `withPerl` globally (for Nginx), not just for openresty (and that's what I asked to mention in the first commit message). The predefined packages stay the same, but the override interface changes.

(In principle, `openresty` could just check for `perl == null` instead of the flag, but I can see the motivation to have things in a cleaner way, especially when half of the versions already disable Perl)
