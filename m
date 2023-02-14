From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 19:24:26 +0000
Message-ID: <216355.c1430264043@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#issuecomment-1430264043
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sbom stands for Software Bill Of Material and describes the various dependencies that went into building an artifact.
That would look like https://gist.github.com/baloo/24e4315f90ff1ebcfc49b4c398e99943 for clipcat.

Various regulations (US (https://www.whitehouse.gov/briefing-room/presidential-actions/2021/05/12/executive-order-on-improving-the-nations-cybersecurity/) and EU (I don't have the document on hand)) will come in effect soon-ish and software vendors will need to publish sbom along with their software.

nix derivations carry those in their definitions as they encode for the various runtime and buildtime dependencies, for the dependencies nix manages. But Rust (and other language (golang, ...)), will manage dependencies directly, and this is not exposed through nix anymore.

This PR is intended as a way to expose the dependencies that goes in the build of a rust binary not handled by nix if that makes sense. Pushing that to `buildRustPackage` is just a way to get sbom files for every rust dependencies at once.
