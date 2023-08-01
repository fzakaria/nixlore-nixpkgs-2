From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 12:56:08 +0000
Message-ID: <246461.c1660257890@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660257890
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do not need to manually edit the file. You can simply set `settings.schema_version` to the value that was used before. 
In your case, `20` would likely work, as it was the [schema version before the current one](https://github.com/NixOS/nixpkgs/commit/1c4975fb1a652c20362b5e6b49142e3d1af1e13b#diff-573ef3a39c668e9aeccf5556ad1da73d74b2e9ad271876a484039bec0fea572cR19).

From thereon, you won't have to touch that option again, except if you want to utilize configuration options that are introduced in a later schema upstream.

I don't see a way to compromise on the default value here, as we'd either never allow newer options by default (e.g., by defaulting to a schema version of `0`), or we sometimes get this breakage.
