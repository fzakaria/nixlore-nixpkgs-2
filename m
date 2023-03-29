From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] glibc: 2.35-224 -> 2.37-8
Date: Wed, 29 Mar 2023 07:28:41 +0000
Message-ID: <188492.c1488080641@nixpkgs.nixlore.dev>
In-Reply-To: <188492@nixpkgs.nixlore.dev>
References: <188492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1488080641
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### DT_HASH

It looks like upstream glibc won't back this out and distros patch it instead.  Not a situation I'm happy about, but that seems to be practically the only down-side of keeping DT_HASH (as it was before 2.36).  Distros do this in various ways, e.g. https://src.fedoraproject.org/rpms/glibc/c/1cd731cf293a236f70ed6d54ff711d6a1342a3d3?branch=rawhide (from a glibc developer)

Long-term prospects don't seem great to me, as any "patch" causes some maintenance burden and older games surely aren't expected to get updates to fix this on their side.
