From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Mon, 20 Mar 2023 08:53:33 +0000
Message-ID: <216285.c1475839995@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1475839995
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree on the duplication part, but not sure how to approach abstraction for both `tools` built from source and  `nuget` packages in a single `buildDotnetTool` closure. We absolutely need both though as some of the `tools` might have `unfree` license without access to `source` (as in the `pbm` above). As to the usefulness of having global tools I can point to this https://github.com/tweag/jupyenv/issues/393 which requires global `interactive` tool as mentioned [here](https://github.com/dotnet/interactive/blob/main/docs/NotebookswithJupyter.md). On a side note, there is also a concept of `workloads` (evolution of xamarin tooling) which works similarly to `tools` by pulling some binaries from `nuget` and placing them in `~/.dotnet/...` and in my opinion should be aligned with implementation of `buildDotnetTool` ([PoC for workloads](https://github.com/Smaug123/nix-maui)).
