From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Mon, 15 Aug 2022 08:00:46 +0000
Message-ID: <186224.c1214727781@nixpkgs.nixlore.dev>
In-Reply-To: <186224@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#issuecomment-1214727781
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazel repository rules can execute arbitrary code, including executing arbitrary processes and inspecting the file system and environment. `buildBazelPackage` does [some cleanup](https://github.com/NixOS/nixpkgs/blob/881ea516cf552fbb159aed4462873762a8297409/pkgs/build-support/build-bazel-package/default.nix#L107-L112), but there's a good chance that something in the loading phase is still OS dependent. I'm not aware of a reliable method to obtain that hash outside of just running on macOS as well.
