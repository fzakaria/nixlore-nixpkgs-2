From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sat, 27 Nov 2021 18:51:36 +0000
Message-ID: <105221.c980784455@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-980784455
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @john-consumable, I am currently testing an upgrade to release-21.11, and the datadog-agent package lost python support: the core golang features (core checks, log collection, process-agent) work OK, but python checks don't load.
This is because the build tag for python support has changed from `cpython` to just `python`. Trying to build the package with that tag fails though, because they added a [`rt-loader` helper library](https://github.com/DataDog/datadog-agent/tree/main/rtloader) to interface with python. My guess is that we'll need to package it first, as a dependency of the agent.

Happy to help on this one, although I'm not that good at packaging.

[Here is the derivation build log](https://github.com/NixOS/nixpkgs/files/7612269/datadog-agent-build.log)
