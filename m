From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymusic-dl: init at 3.0.1
Date: Wed, 05 Jan 2022 07:54:00 +0000
Message-ID: <153564.r844294123@nixpkgs.nixlore.dev>
In-Reply-To: <153564@nixpkgs.nixlore.dev>
References: <153564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153564#pullrequestreview-844294123
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a CLI tool not a module. Consider using `python3.pkgs.buildPythonApplication` and move it to `tools/audio` or where it make sense.

If it's a module which will be used by other Python parts then add it `with python3Packages; toPythonApplication` to `all-packages.nix`.
