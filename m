From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omnisharp-roslyn: use buildDotnetModules
Date: Mon, 20 Jun 2022 21:41:10 +0000
Message-ID: <178004.c1160868048@nixpkgs.nixlore.dev>
In-Reply-To: <178004@nixpkgs.nixlore.dev>
References: <178004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178004#issuecomment-1160868048
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After running nixpkgs-review on this I noticed `openvino` and its python modules fail to build, although I dont think those are regressions caused by this PR. If you could confirm thats the case and resolve the conflicts I'll gladly merge this :)

`openvivo` uses `srcOnly`, which seems to have triggered the rebuild. But as I checked, this package also fails to build on latest `master`, and the `onnx_src` attribute seems to generate in the same way both on this branch and `master` (with only the name changed). So I don't think this is caused by these changes.

> Also, could you squash the `omnisharp-dotnet: use buildDotnetModule` and `omnisharp-rosylin: add mdarocha to maintainers` commits? `build-dotnet-module` -> `buildDotnetModule` for [70b863f](https://github.com/NixOS/nixpkgs/commit/70b863f0ef933e702215c38926026c2c75c577f3) is also a bit more consistent with the previous commit descriptions.

Done
