From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Wed, 13 Sep 2023 20:38:17 +0000
Message-ID: <254915.c1718285452@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1718285452
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'd rather set `meta.knownVulnerabilities` than fail the build. I think we can just set both `meta.knownVulnerabilities` and disable the `installCheck` based on the same `stdenv.hostPlatform.isStatic || stdenv.buildPlatform != stdenv.hostPlatform` conditional
