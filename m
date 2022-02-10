From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Thu, 10 Feb 2022 20:15:47 +0000
Message-ID: <158534.c1035453409@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1035453409
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just go the same route as brew?, the dependencies are only required at build-time.

That what I’m doing in the MoltenVK derivation. The difference is I’m overriding the source to existing derivations (using the upstream commit hashes) instead of building the dependencies myself.

The exception is Cereal, which has [several][cve1] [CVEs][cve2] that affect versions prior to 1.3.1 (which I believe Nix is patching in its derivation).

I think what’s being expressed here is that the upstream Vulkan stuff should have stable versioning now, so we should be able to rely on those releases. I’m not convinced though.

SPIRV-Cross hasn’t had a release since 1.1.5. glslang releases appear completely haphazard. The latest version is listed as ‘master-tot’, but there are newer tags (11.7) and tags that are newer but not listed (11.8). I don’t think MoltenVK even picked a commit that’s tagged.

So I punted. Like I said above, I overrode all the dependencies (except Cereal) with the commits MoltenVK has specified in `ExerternalRevisions`. I suppose it’s not great, but Nix at least allows us to reuse the existing derivations.

[cve1]: https://nvd.nist.gov/vuln/detail/CVE-2020-11104
[cve2]: https://nvd.nist.gov/vuln/detail/CVE-2020-11105
