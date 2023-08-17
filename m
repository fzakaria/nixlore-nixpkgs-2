From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Intel OneVPL-intel-gpu
Date: Thu, 17 Aug 2023 18:31:32 +0000
Message-ID: <249596.c1682770831@nixpkgs.nixlore.dev>
In-Reply-To: <249596@nixpkgs.nixlore.dev>
References: <249596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249596#issuecomment-1682770831
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regards to the migration path. I think Intel's solution is to keep `intel-media-sdk` around on the system, but make it dispatch to `oneVPL` at runtime on Alder Lake+. Quoting the `intel-media-sdk` readme:

> Pay attention that Intel® Media SDK has forward compatibility with new VPL runtime (libmfx-gen.so.1.2) in the scope of API features supported by both 1.x and 2.x API series. As such, if application is built against Intel® Media SDK, it still can work on new platforms. For that purpose Media SDK Dispatcher loads either Media SDK Legacy Runtime (libmfxhw64.so.1) or VPL Runtime (libmfx-gen.so.1.2) depending on the underlying platform. See support matrix below.

Then existing applications can just be compiled against `intel-media-sdk`, but they will use `oneVPL` under the hood on newer systems.

That would provide us with an easy path forward for the time being as well, I think. At least, that should buy us some time for the community to come to a consensus on how to move forward.
