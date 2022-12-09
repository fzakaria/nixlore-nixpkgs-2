From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Fri, 09 Dec 2022 11:04:16 +0000
Message-ID: <205127.c1344162303@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1344162303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me elaborate.  My understanding of the current design:
- TLS-related libs prefer not to have any CA certs in closure and during runtime default to OS's current bundle (impure... similarly to the impure changes to real date and servers on the internet)
- in case certs are needed in tests (not common because they don't have internet access), they put `cacert` into inputs
- I'd expect that `certifi` will be used similarly to `cacert`
