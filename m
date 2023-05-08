From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep $ORIGIN in Runpaths?
Date: Mon, 08 May 2023 22:47:22 +0000
Message-ID: <225240.c1539159050@nixpkgs.nixlore.dev>
In-Reply-To: <225240@nixpkgs.nixlore.dev>
References: <225240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225240#issuecomment-1539159050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://github.com/NixOS/nixpkgs/pull/226038 to save the trouble, but this is arguably is a dirty hack. I think we should keep adding `patchelf --add-needed` to make dependencies explicit, because this would be more consistent with the rest of nixpkgs. That said, it would be somewhat nice, if these libraries used DT_NEEDED instead of dlopen in the first place: https://github.com/NVIDIA/build-system-archive-import-examples/issues/5
